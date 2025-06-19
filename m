From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Thu, 19 Jun 2025 02:58:21 +0000
Message-ID: <417968.rc2155949577@nixpkgs.nixlore.dev>
In-Reply-To: <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2155949577
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -1,41 +1,30 @@
> [...]
> -  ];
> +  buildAndTestSubdir = "pyrefly";
> +  cargoHash = "sha256-EkGw7y5NtJ6Yd3DzL4z+81I0v5WyIwZ28klHXMqHjJc=";
>  
> -  nativeCheckInputs = [ versionCheckHook ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  RUSTC_BOOTSTRAP = true;

`minor-nitpick` (can ignore): Other than what's already been said about `env`, add a little comment above the env var like there was previously, saying why it's necessary.
