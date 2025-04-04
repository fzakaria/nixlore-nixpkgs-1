From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: init at 0.11.0
Date: Fri, 04 Apr 2025 18:48:34 +0000
Message-ID: <395433.rc2029287348@nixpkgs.nixlore.dev>
In-Reply-To: <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev> <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433#discussion_r2029287348
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    OPENSSL_NO_VENDOR = 1;
> +    SH4D0WUP_GCC_BINARY = lib.getExe gcc;
> +    SH4D0WUP_GO_BINARY = lib.getExe go;
> +    SH4D0WUP_PODMAN_BINARY = lib.getExe podman;
> +    SH4D0WUP_RUSTC_BINARY = lib.getExe' rustc "rustc";
> +    SH4D0WUP_SQ_BINARY = lib.getExe sequoia-sq;
> +  };
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheck = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

```
