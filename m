From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: init at
Date: Wed, 02 Oct 2024 13:22:26 +0000
Message-ID: <345352.rc1784522824@nixpkgs.nixlore.dev>
In-Reply-To: <345352.patch.10b646cecb20@nixpkgs.nixlore.dev>
References: <345352@nixpkgs.nixlore.dev> <345352.patch.10b646cecb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345352#discussion_r1784522824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +
> +  disabledTestPaths = [
> +    "test/test_tokenizers.py"
> +  ];
> +
> +  # Tests require `mlx` which is not supported on linux.
> +  doCheck = false;

```suggestion
  doCheck = stdenv.hostPlatform.isDarwin;
```
