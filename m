From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Fri, 07 Mar 2025 15:17:28 +0000
Message-ID: <381075.rc1985247877@nixpkgs.nixlore.dev>
In-Reply-To: <381075.rc1977474117@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev> <381075.rc1977474117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#discussion_r1985247877
X-GitHub-Login: nh2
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

I've had a look -- the patch looks safe enough to keep, and it might save people some time if e.g. nixpkgs drops boost 1.83, before Ceph supports newer boost upstream.
