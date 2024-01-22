From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 13:02:53 +0000
Message-ID: <281858.rc1461833061@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1460716847@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1460716847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1461833061
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -167,6 +167,18 @@ let
> [...]
> +      # Ceph does not support `cryptography` > 40 yet:
> +      #     https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
> +      # We pin the older `cryptography_40` here;
> +      # this also forces us to pin an older `pyopenssl` because the current one
> +      # is not compatible with older `cryptography`, see:
> +      #     https://github.com/pyca/pyopenssl/blob/d9752e44127ba36041b045417af8a0bf16ec4f1e/CHANGELOG.rst#2320-2023-05-30
> +      cryptography = super.cryptography_40;
> +      pyopenssl = super.pyopenssl_23_1;

I've implemented it now, but I think there's a risk that this might break more often when the overridden package is updated (e.g. the list of dependencies changes). Let's see how it goes.
