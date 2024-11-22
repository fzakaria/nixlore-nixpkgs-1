From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desk-exec: init at 1.0.2
Date: Fri, 22 Nov 2024 06:17:06 +0000
Message-ID: <356280.rc1853340298@nixpkgs.nixlore.dev>
In-Reply-To: <356280.rc1853068462@nixpkgs.nixlore.dev>
References: <356280@nixpkgs.nixlore.dev> <356280.rc1853068462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356280#discussion_r1853340298
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-pK1WDtGkpPZgFwEm59TqoH7EkKPQivNuvsiOG0dbum4=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    pushd target/${stdenv.hostPlatform.config}/release/dist
> +      installShellCompletion desk-exec.{bash,fish}

Maybe you're right according to https://github.com/NixOS/nixpkgs/blob/2449d96e59f16bb844642890fb0dd7f85a503462/doc/hooks/installShellFiles.section.md?plain=1#L55
