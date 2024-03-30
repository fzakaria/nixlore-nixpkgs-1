From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 15:43:38 +0000
Message-ID: <299618.rc1545444472@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1545427857@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1545427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1545444472
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  combinedFlags = "--skip-registry=all --compiler=${lib.getExe compiler} ${toString dubFlags}";
> +  combinedBuildFlags = "${combinedFlags} --build=${dubBuildType} ${toString dubBuildFlags}";
> +  combinedTestFlags = "${combinedFlags} ${toString dubTestFlags}";
> +in
> +stdenv.mkDerivation (
> +  builtins.removeAttrs args [
> +    "dubDeps"
> +    "extraDubDeps"

Yeah, I forgot about this completely. Now only `dubLock` is in the list.
However, the other inputs will get put into the builder as environment variables (if `__structuredAttrs` is not enabled). Should those also be filtered out?

Or maybe we could keep them and use `finalAttrs.xyz` to reference them, so that we can do `overrideAttrs` on the package. Not sure about how much builders should support overriding ATM. I've read about a builder helper unification plan, but I think it's not going to happen soon.
