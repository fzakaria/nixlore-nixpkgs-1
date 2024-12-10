From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cvs: fetch up to date version of the debian patchset
Date: Tue, 10 Dec 2024 23:31:46 +0000
Message-ID: <364035.rc1879072400@nixpkgs.nixlore.dev>
In-Reply-To: <364035.patch.759c65c3b5c0@nixpkgs.nixlore.dev>
References: <364035@nixpkgs.nixlore.dev> <364035.patch.759c65c3b5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364035#discussion_r1879072400
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
> @@ -1,8 +1,12 @@
> [...]
> +let
> +  debianRevision = "real-30";
> +in
>  
>  stdenv.mkDerivation rec {
>    pname = "cvs";
> -  version = "1.12.13";
> +  version = "1.12.13+${debianRevision}";

I'm not sure how adding this works with `fetchurl` below. I was able to build fine (I guess because hash didn't change) but when trying `fetchurl` on its own it fails.
```
nix-build -E - <<EOF
with import <nixpkgs>{};
fetchurl {
  url = "mirror://savannah/cvs/source/feature/1.12.13+real-30/cvs-1.12.13+real-30.tar.bz2";
  hash  = lib.fakeHash;
}
EOF
```
