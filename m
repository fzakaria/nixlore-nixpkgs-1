From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sun, 29 Dec 2024 11:40:35 +0000
Message-ID: <368638.rc1899114699@nixpkgs.nixlore.dev>
In-Reply-To: <368638.rc1898974594@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev> <368638.rc1898974594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#discussion_r1899114699
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -21,202 +23,237 @@
> [...]
> +      makeBinaryWrapper
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/Applications $out/bin
> +      cp -r bitwarden.app $out/Applications
> +      makeBinaryWrapper $out/Applications/bitwarden.app/Contents/MacOS/bitwarden $out/bin/bitwarden

@drupol It still uses `makeBinaryWrapper`, it’s [just an alias](https://github.com/NixOS/nixpkgs/blob/fd90f5c2114cf3d6e562ba1fbe3e80b1b74ae6a9/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh#L38) so long as `makeBinaryWrapper` is what’s actually in the nativeBuildInputs. But, like I said, I’m indifferent here as to alias vs. not (indeed the shell wrapper has downsides on Darwin).
