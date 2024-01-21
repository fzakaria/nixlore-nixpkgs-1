From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Sun, 21 Jan 2024 04:41:11 +0000
Message-ID: <281858.rc1460716847@nixpkgs.nixlore.dev>
In-Reply-To: <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1460716847
X-GitHub-Login: dotlambda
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

```suggestion
      cryptography = super.cryptography.overridePythonAttrs (old: {
        version = "40.0.1";
        ...
      });
      pyopenssl = super.pyopenssl.overridePythonAttrs (old: {
        ...
      });
```
