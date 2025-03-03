From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Mon, 03 Mar 2025 12:54:08 +0000
Message-ID: <381075.rc1977474117@nixpkgs.nixlore.dev>
In-Reply-To: <381075.patch.f2d31558b8d4@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev> <381075.patch.f2d31558b8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#discussion_r1977474117
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -363,12 +372,6 @@ rec {
> [...]
>  
> -      (fetchpatch2 {
> -        name = "ceph-gcc-14.patch";
> -        url = "https://github.com/ceph/ceph/commit/0eace4ea9ea42412d4d6a16d24a8660642e41173.patch?full_index=1";
> -        hash = "sha256-v+AExf/npe4NgmVl2j6o8860nwF9YuzC/vR0TWxTrIE=";
> -      })
> -
>        ./boost-1.85.patch

Given that this commit switches to boost 1.83, maybe the boost 1.85+ patches could be dropped to be closer to "vanilla" (i.e. less patches being better) until 1.86 becomes viable upstream (in which case the patches shouldn't be needed anyway)?
I haven't looked at the patches so they could very well be needed with 1.83 too, and it's only a minor nit anyway, feel free to resolve at your leisure.
