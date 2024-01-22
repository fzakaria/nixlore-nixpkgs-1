From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 16:57:07 +0000
Message-ID: <281858.rc1462147845@nixpkgs.nixlore.dev>
In-Reply-To: <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1462147845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -166,7 +169,74 @@ let
> [...]
> +            hash = "sha256-KAPy+LHpX2FEGZJsfm9V2CivxhTKXtYVQ4d65mjMNHI=";
> +          };
> +        in
> +        {
> +          version = cryptographyOverrideVersion;
> +          cryptography-vectors = self.cryptography-vectors;
> +
> +          src = cryptographySrc;

```suggestion
          src = fetchPypi {
            inherit (old) pname;
            version = cryptographyOverrideVersion;
            hash = "sha256-KAPy+LHpX2FEGZJsfm9V2CivxhTKXtYVQ4d65mjMNHI=";
          };
```
