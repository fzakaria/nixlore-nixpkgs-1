From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Tue, 08 Jul 2025 17:12:03 +0000
Message-ID: <422358.rc2193043163@nixpkgs.nixlore.dev>
In-Reply-To: <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev> <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#discussion_r2193043163
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bongocat/package.nix b/pkgs/by-name/bo/bongocat/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    pnpm run build:icon
> +    pnpm run build:vite
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 target/${stdenv.hostPlatform.config}/release/bongo-cat $out/libexec/bongocat

Just a habit, I guess，https://github.com/NixOS/nixpkgs/blob/4a0129eb7df9ed01143f723a7616aaad3a3037e2/pkgs/development/tools/electron/wrapper.nix#L32
