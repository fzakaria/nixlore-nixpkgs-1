From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Thu, 23 May 2024 08:15:17 +0000
Message-ID: <309595.rc1611223505@nixpkgs.nixlore.dev>
In-Reply-To: <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev> <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#discussion_r1611223505
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -28,21 +28,18 @@ assert !cppSupport || !mpiSupport;
> [...]
> -        majorMinorPatch = with lib.versions; "${major version}.${minor version}.${patch version}";
> -      in
> -      "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${majorMinor}/hdf5-${majorMinorPatch}/src/hdf5-${version}.tar.bz2";
> -    sha256 = "sha256-lCXyJO110SgLtG1vJpI92Tj5BA5+rr9X5m7HNXwI+Rc=";
> +  src = fetchFromGitHub {
> +    owner = "HDFGroup";
> +    repo = "hdf5";
> +    rev = "hdf5_${version}";

If the `finalAttrs` suggestion above is accepted the following change is necessary:
```suggestion
    rev = "hdf5_${finalAttrs.version}";
```
