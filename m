From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Wed, 24 Jan 2024 14:29:59 +0000
Message-ID: <281858.rc1464998236@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1464940859@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1464940859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1464998236
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -166,7 +169,73 @@ let
> [...]
> +      #     https://github.com/pyca/pyopenssl/blob/d9752e44127ba36041b045417af8a0bf16ec4f1e/CHANGELOG.rst#2320-2023-05-30
> +      cryptography-vectors = (self.callPackage ../../../development/python-modules/cryptography/vectors.nix { }).overridePythonAttrs (old: {
> +        src = fetchPypi {
> +          pname = "cryptography_vectors";
> +          version = cryptographyOverrideVersion;
> +          hash = "sha256-hGBwa1tdDOSoVXHKM4nPiPcAu2oMYTPcn+D1ovW9oEE=";
> +        };
> +      });

> Is there a drawback of running the tests?

Ah, I see, because it requires the overridability of `cryptography-vectors` which you want to avoid in https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1464941825.

OK, I've disabled tests as requested in any case with the latest force-push of this PR.
