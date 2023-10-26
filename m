From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Thu, 26 Oct 2023 13:30:34 +0000
Message-ID: <262602.rc1373182746@nixpkgs.nixlore.dev>
In-Reply-To: <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev> <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#discussion_r1373182746
X-GitHub-Login: fufexan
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

You should probably only import `Security` and have it inherited in the `callPackage` call.
