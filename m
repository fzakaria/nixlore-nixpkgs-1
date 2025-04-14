From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapitester: init at 0.5
Date: Mon, 14 Apr 2025 16:43:08 +0000
Message-ID: <398429.rc2042518448@nixpkgs.nixlore.dev>
In-Reply-To: <398429.rc2041997918@nixpkgs.nixlore.dev>
References: <398429@nixpkgs.nixlore.dev> <398429.rc2041997918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398429#discussion_r2042518448
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  HIDAPITESTER_VERSION = finalAttrs.version;
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postUnpack = ''
> +    cp --no-preserve=mode -r ${hidapi.src} hidapi
> +    export HIDAPI_DIR=$PWD/hidapi
> +  '';

Understood, so I revert this one
