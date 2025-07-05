From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: remove bundled jre on darwin
Date: Sat, 05 Jul 2025 06:05:14 +0000
Message-ID: <421252.rc2186814031@nixpkgs.nixlore.dev>
In-Reply-To: <421252.patch.cb4e3cca2e3f@nixpkgs.nixlore.dev>
References: <421252@nixpkgs.nixlore.dev> <421252.patch.cb4e3cca2e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421252#discussion_r2186814031
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -55,18 +55,32 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    ''
> +    # remove the bundled JRE configuration on Darwin
> +    # dont use substituteInPlace here because it would match "-vmargs"
> +    + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
> +      sed -i -e '/^-vm$/{
> +          N
> +          d
> +      }' Contents/Eclipse/dbeaver.ini

Anyway we can write the sed invocation in one line?
