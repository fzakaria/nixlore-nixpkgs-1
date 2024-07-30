From: "andyhhp" <andyhhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Tue, 30 Jul 2024 19:21:00 +0000
Message-ID: <324693.rc1697463308@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1697463308
X-GitHub-Login: andyhhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,696 @@
> [...]
> +  ocamlPackages,
> +  openssl,
> +  perl,
> +  python311Packages,
> +  xz,
> +  yajl,
> +  zlib,
> +  zstd,

Having just spend a lot of time stripping bogus/obsolete deps out of Xen's CI build containers, here are a few I prepared earlier...

https://github.com/xen-project/xen/commit/1ddc8c1bad93aa6cbfe616dd72333460c47f96c9
https://github.com/xen-project/xen/commit/a8bc31be0103475772e23fc47fedcd09d71fe7c5

Obviously the package names will be a little different, but I have split them as best as I can by build area.  Runtime dependencies are a bit more tricky.

Pretty much any dockerfile in https://github.com/xen-project/xen/tree/master/automation/build which uses HEREDOCS (i.e. I patched it recently) should be stripped down to the actual dependencies, rather than an 2-decade-old list of stale ones.
