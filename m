From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sun, 18 Feb 2024 10:55:36 +0000
Message-ID: <287792.rc1493737650@nixpkgs.nixlore.dev>
In-Reply-To: <287792.patch.f74855a4f0f4@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev> <287792.patch.f74855a4f0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#discussion_r1493737650
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -184,6 +185,16 @@ let
> [...]
> +      # Disable: Add runtime checking of golang version
> +      lib.optional (lib.versionAtLeast k3sVersion "1.28")
> +        (fetchpatch {
> +          # https://github.com/k3s-io/k3s/pull/9054
> +          url = "https://github.com/k3s-io/k3s/commit/b297996b9252b02e56e9425f55f6becbf6bb7832.patch";
> +          hash = "sha256-xBOY2jnLhT9dtVKtq26V9QUnuX1q6E/9UcO9IaU719U=";
> +          revert = true;
> +        });

```suggestion
      lib.optionals (lib.versionAtLeast k3sVersion "1.28") [
        (fetchpatch {
          # https://github.com/k3s-io/k3s/pull/9054
          url = "https://github.com/k3s-io/k3s/commit/b297996b9252b02e56e9425f55f6becbf6bb7832.patch";
          hash = "sha256-xBOY2jnLhT9dtVKtq26V9QUnuX1q6E/9UcO9IaU719U=";
          revert = true;
        })
      ];
```
