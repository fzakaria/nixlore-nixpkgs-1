From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation doesn't evaluate with custom module adding `config` & `options` to a submodule
Date: Mon, 07 Apr 2025 20:13:56 +0000
Message-ID: <396849.c2784517781@nixpkgs.nixlore.dev>
In-Reply-To: <396849@nixpkgs.nixlore.dev>
References: <396849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396849#issuecomment-2784517781
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to
- https://github.com/NixOS/nixpkgs/pull/149532

Since that change, the majority of options is evaluated in a cacheable way as part of a build rather than your normal documentation evaluation. This doesn't applies to modules that aren't part of NixOS, so this creates a divide between the nginx module being rendered in a build, and your own configuration being rendered as part of evaluation.
Most of the time, this works out just fine, because many modules don't interact in such a way that their option declarations depend on the presence of most other modules.

In your example we do appear to have such a dependency, as you are extending a module on the other side of the split.

In this instance, two distinct and sufficient fixes are possible:

### Disable definition name checking

This is arguably not needed for documentation generation, and can be disabled.
However, this change also disables it for normal evaluations, which is not desirable.

```diff
         config = mkMerge [
+          { _module.check = false; }
           (mkIf config.enableRejectAllRobotsTxt {
```

### Include the NixOS nginx module again

This adds it to the side of the split where you need it.
I assume the conflict is handled correctly - at least it builds.

```diff
   config = {
     documentation.nixos.includeAllModules = true;
+    documentation.nixos.extraModules = [ (modulesPath + "/services/web-servers/nginx/default.nix") ];
   };
```

### Proper fix

https://github.com/NixOS/nixpkgs/pull/396907 disables `_module.check` during docs generation in submodules.

I'm not sure if `_module.check = false;` is relevant for the NixOS root `evalModules` call - we might want a similar solution for the root at some point, but I'm not convinced of that yet.
