From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Thu, 26 Oct 2023 13:40:56 +0000
Message-ID: <262602.rc1373202132@nixpkgs.nixlore.dev>
In-Reply-To: <262602.rc1373182746@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev> <262602.rc1373182746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#discussion_r1373202132
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security

this is something nix-init does, I assume it has a purpose?

but looks like the program does not work on darwin anyway, so probably can be removed as a whole
