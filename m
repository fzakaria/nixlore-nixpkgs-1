From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 13:02:56 +0000
Message-ID: <281858.rc1461833133@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1460716854@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1460716854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1461833133
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -167,6 +167,18 @@ let
> [...]
> +      # is not compatible with older `cryptography`, see:
> +      #     https://github.com/pyca/pyopenssl/blob/d9752e44127ba36041b045417af8a0bf16ec4f1e/CHANGELOG.rst#2320-2023-05-30
> +      cryptography = super.cryptography_40;
> +      pyopenssl = super.pyopenssl_23_1;
> +
> +      # Ceph does not support `kubernetes` >= 19, see:
> +      #     https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900324090
> +      kubernetes = super.kubernetes_18;

Done.
