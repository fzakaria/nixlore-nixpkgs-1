From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 15:10:15 +0000
Message-ID: <299618.rc1545427857@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1545427857
X-GitHub-Login: symphorien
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

I think you forgot to remove extraDubDeps here
