From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Tue, 08 Jul 2025 03:24:17 +0000
Message-ID: <421299.rc2191395823@nixpkgs.nixlore.dev>
In-Reply-To: <421299.patch.d3480017f679@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev> <421299.patch.d3480017f679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#discussion_r2191395823
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  patches = [
> +    ./env-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/config/config.go \
> +      --replace-fail "%ENV_PATH%" ${env-dir}
> +  '';

```suggestion
  patches = [
    (replaceVars ./env-path.patch { ENV_PATH = env-dir; })
  ];
```
