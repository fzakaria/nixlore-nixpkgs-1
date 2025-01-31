From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: init at 0.0.29
Date: Fri, 31 Jan 2025 19:34:35 +0000
Message-ID: <375965.rc1937843789@nixpkgs.nixlore.dev>
In-Reply-To: <375965.rc1937423213@nixpkgs.nixlore.dev>
References: <375965@nixpkgs.nixlore.dev> <375965.rc1937423213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375965#discussion_r1937843789
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  # Writes $HOME/Library/Application Support on darwin
> +  doInstallCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
> +  };

Will it work properly, given that there are tags like `v0.0.28-test7`? (Which should be ignored.)
