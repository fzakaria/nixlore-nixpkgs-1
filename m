From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Thu, 23 May 2024 08:14:41 +0000
Message-ID: <309595.rc1611222548@nixpkgs.nixlore.dev>
In-Reply-To: <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev> <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#discussion_r1611222548
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -28,21 +28,18 @@ assert !cppSupport || !mpiSupport;
>  let inherit (lib) optional optionals; in
>  
>  stdenv.mkDerivation rec {

There seems to be a preference for using `finalAttrs` over `rec`… (remember add `)` at the end of the package to close the newly opened `(` here)
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
