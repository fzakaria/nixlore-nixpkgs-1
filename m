From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't copy nginx/httpd vhost options to service modules using nginx
Date: Tue, 21 May 2024 15:07:31 +0000
Message-ID: <313412.c2122851792@nixpkgs.nixlore.dev>
In-Reply-To: <313412@nixpkgs.nixlore.dev>
References: <313412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313412#issuecomment-2122851792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * every option increases the evaluation time

Not wrong as a general rule of thumb, but it does not apply for options in un-evaluated submodules, and also not when `_module.check = false`. We might not want the latter, so here's a counterexample showing the prior.

```diff
--- a/nixos/modules/services/web-apps/jirafeau.nix
+++ b/nixos/modules/services/web-apps/jirafeau.nix
@@ -79,7 +79,7 @@ in
     };
 
     nginxConfig = mkOption {
-      type = types.submodule
+      type = throw "" types.submodule
         (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = literalExpression ''
```

The above does break documentation, whose evaluation is cached anyway, so we can ignore that for the purpose of the example.

```
nix-repl> :b (nixos { fileSystems."/".device = "x"; boot.loader.grub.enable = false; documentation.enable = false; }).toplevel
...
This derivation produced the following outputs:
...
```

I could even build with `throw "" mkOption` there, but I don't want to give a false impression; don't have a good rule of thumb for when that works. Option tree handling is not optimal yet; see https://github.com/NixOS/nixpkgs/issues/291536.

------

Regardless, this pattern is wrong for a different reason. Option types are not guaranteed to be idempotent when their computed option values are reinterpreted as definitions (and then resolved and merged for the final nginx config). In fact it's easy to find an example where it goes wrong: all _properties_ are lost, such as `mkForce`, `mkBefore`, etc.
The way to preserve all that and only merge once is to use [`types.deferredModule`](https://nixos.org/manual/nixos/stable/index.html#sec-option-types-submodule) (sorry for the bad fragment; we should stop using definition lists imo), or such types as `attrsOf (deferredModule)`, if needed.

This solves the semantic issue, and gets rid of the duplicated option docs.

(OT: you *could* recover them with `deferredModuleWith { staticModules }` if you ever needed to, and [if it's ok to import that set of modules](https://github.com/NixOS/nixpkgs/issues/295690))

------




> * some of the options don't even make any sense

Impossible to prevent in general, but absolutely agreed for docs. `deferredModule` will only render e.g. `nginxConfig`, but no sub-options.

It does make sense to have little convenience options for common modifications, although that could become a bit too arbitrary and bloated too. Maintainers will have to strike a balance.
