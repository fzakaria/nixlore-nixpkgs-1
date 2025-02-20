From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Thu, 20 Feb 2025 18:49:57 +0000
Message-ID: <358856.rc1964170539@nixpkgs.nixlore.dev>
In-Reply-To: <358856.rc1962081120@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev> <358856.rc1962081120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#discussion_r1964170539
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = lib.optional (!withGoolm) olm;
> +  tags = lib.optional withGoolm "goolm";
> +
> +  passthru.updateScript = nix-update-script { };
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +

> `passthru` should be at the bottom, right before `meta`

Hm? Please provide any guidline that says so.
