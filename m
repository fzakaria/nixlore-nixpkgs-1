From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Mon, 19 May 2025 06:47:15 +0000
Message-ID: <386646.rc2094956304@nixpkgs.nixlore.dev>
In-Reply-To: <386646.rc2094059553@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.rc2094059553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2094956304
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstallPhase
> +
> +    install -Dm644 ${src}/io.edcd.EDMarketConnector.png $out/share/icons/hicolor/512x512/apps/io.edcd.EDMarketConnector.png

> It might be possible to package the app using buildPythonPackage even

Not that i know of. It doesn't use either of the 2 ways `buildPythinPackage` works to build Python apps.

If you know how I can rewrite it I will do so, but I asked on Discord when I was unsuccessful with `buildPythonPackage` and this is what people came up with.
