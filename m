From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime: init at 2.8.4
Date: Mon, 19 May 2025 16:24:12 +0000
Message-ID: <408772.rc2096101117@nixpkgs.nixlore.dev>
In-Reply-To: <408772.patch.1efdb2091bd3@nixpkgs.nixlore.dev>
References: <408772@nixpkgs.nixlore.dev> <408772.patch.1efdb2091bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408772#discussion_r2096101117
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      }/share/fonts/truetype/Inter[opsz,wght].ttf" src/app/Inter.ttf
> +
> +      substituteInPlace ./src/app/layout.tsx \
> +        --replace-quiet 'import { Inter } from "next/font/google"' 'import localFont from "next/font/local"' \
> +        --replace-quiet 'const inter = Inter({ subsets: ["latin"] })' 'const inter = localFont({ src: "./Inter.ttf" })'
> +
> +      runHook postPatch
> +    '';

Thanks. The suggestion spruced the derivation up a bit.
