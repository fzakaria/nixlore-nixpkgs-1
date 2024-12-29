From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sun, 29 Dec 2024 11:38:18 +0000
Message-ID: <368638.rc1899114255@nixpkgs.nixlore.dev>
In-Reply-To: <368638.rc1898973868@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev> <368638.rc1898973868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#discussion_r1899114255
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -21,202 +23,237 @@
> [...]
> +      undmg
> +      makeBinaryWrapper
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/Applications $out/bin
> +      cp -r bitwarden.app $out/Applications

It’s not case-sensitive *by default*, it is possible to have case-sensitive HFS+ or APFS. Additionally, this would break cross-compilation on case-sensitive filesystems.
