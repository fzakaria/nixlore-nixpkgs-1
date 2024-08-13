From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Tue, 13 Aug 2024 05:26:49 +0000
Message-ID: <329721.rc1714684569@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951994@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1714684569
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  withExt2 ? lib.meta.availableOn stdenv.hostPlatform e2fsprogs,
> +  e2fsprogs,
> +  withAcl ? lib.meta.availableOn stdenv.hostPlatform acl,
> +  acl,
> +  withBzip2 ? true,
> +  bzip2,
> +  withLzma ? true,
> +  xz, # lzma

I also tried to get `acl` to build a while back. The problem is the APIs for xattrs are different between Darwin and Linux. `attr` fails to build because it doesn’t support the Darwin ones.

For example, `listxattr` takes an options argument on Darwin but not Linux:
* https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/listxattr.2.html
* https://www.man7.org/linux/man-pages/man2/listxattr.2.html
