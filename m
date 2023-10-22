From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hsa-amd-aqlprofile-bin: 5.7.0 -> 5.7.1
Date: Sun, 22 Oct 2023 19:56:36 +0000
Message-ID: <262750.rc1367961290@nixpkgs.nixlore.dev>
In-Reply-To: <262750.patch.a593ca397301@nixpkgs.nixlore.dev>
References: <262750@nixpkgs.nixlore.dev> <262750.patch.a593ca397301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262750#discussion_r1367961290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix b/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix
> @@ -29,11 +25,13 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      mkdir -p $out
> -    cp -a opt/rocm-${version}/* $out
> +    cp -a opt/rocm-${finalAttrs.version}/* $out
>  
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = updateScript { inherit (finalAttrs) version; };

```suggestion
  passthru.updateScript = (callPackage ./update.nix { }) { inherit (finalAttrs) version; };
```
