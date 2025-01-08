From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 22:06:29 +0000
Message-ID: <372170.rc1907917763@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1907788943@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1907788943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907917763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +  exampleEval = lib.evalModules {
> +    modules = [
> +      {
> +        options.services = mkOption {
> +          type = types.attrsOf (
> +            types.submoduleWith {
> +              class = "service";

It's very basic "type checking" so that you don't load a normal NixOS module where a service is expected or vice versa.
The typing is "gradual" - if you don't specify it in a module or submodule, that counts as a match. In practice, this means modules have to specify `_class` to get this benefit. It's not so widely used yet. I think it's a 2 or 3 year old feature, but limited usefulness and not widely advertized. Flake-parts [`flake.modules`](https://flake.parts/options/flake-parts-modules.html) does set it, but that's more recent.
See also [`evalModules` `class`](https://nixos.org/manual/nixpkgs/stable/index.html#module-system-lib-evalModules-param-class) in the manual.
