From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laze: init at 0.1.35
Date: Thu, 15 May 2025 11:38:01 +0000
Message-ID: <407088.rc2090971783@nixpkgs.nixlore.dev>
In-Reply-To: <407088.rc2090961681@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev> <407088.rc2090961681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088#discussion_r2090971783
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laze/package.nix b/pkgs/by-name/la/laze/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-xiJz+JEF5feytwYgml+mfrarmLPntKbxCAQQvBnwAkI=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

The default is to try both `--help` and `--version` (in this order iirc) so I would prefer to specify the argument explicitly
