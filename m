From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 29 Sep 2025 12:47:52 +0000
Message-ID: <423867.rc2387827357@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375588036@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375588036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2387827357
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +
> +  sidekiqUnits = lib.attrsets.mapAttrs' (
> +    name: processCfg:
> +    lib.nameValuePair "dawarich-sidekiq-${name}" (
> +      let
> +        jobClassArgs = toString (builtins.map (c: "-q ${c}") processCfg.jobClasses);
> +        jobClassLabel = toString ([ "" ] ++ processCfg.jobClasses);
> +        threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);

I think this is not equivalent 🤔 Isn't `or` just for undefined attributes? And even then I think you got it the wrong way around?

```
❯ nix repl
Nix 2.28.5
Type :? for help.
nix-repl> a = {foo = null;}

nix-repl> b = {bar = 123;}

nix-repl> a.foo or b.bar
null
```
