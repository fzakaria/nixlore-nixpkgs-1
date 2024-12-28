From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sat, 28 Dec 2024 19:10:24 +0000
Message-ID: <368638.rc1898974594@nixpkgs.nixlore.dev>
In-Reply-To: <368638.patch.735c4af1818c@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev> <368638.patch.735c4af1818c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#discussion_r1898974594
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

Alias also works, I’m indifferent.

```suggestion
      makeWrapper $out/Applications/bitwarden.app/Contents/MacOS/bitwarden $out/bin/bitwarden
```
