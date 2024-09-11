From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Wed, 11 Sep 2024 08:58:12 +0000
Message-ID: <335478.rc1753684650@nixpkgs.nixlore.dev>
In-Reply-To: <335478.rc1753542161@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.rc1753542161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1753684650
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [
> +    pkg-config
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.AppKit ] else [ fontconfig ];
> +
> +  # Fix: Failed to launch application: WinitEventLoop(RecreationAttempt)

If we don't patch these libraries into `objdiff` executable, it will throw this nonsense error and refuse to start. I just added it here so others will be able to find clues by searching for existing packages in nixpkgs.
