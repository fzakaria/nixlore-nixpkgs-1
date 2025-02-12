From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small flatpak fixes
Date: Wed, 12 Feb 2025 20:14:20 +0000
Message-ID: <381532.rc1953334404@nixpkgs.nixlore.dev>
In-Reply-To: <381532.rc1953321743@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev> <381532.rc1953321743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532#discussion_r1953334404
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -74,10 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
>        "out"
>        "dev"
>      ]
> -    ++ lib.optionals (withDocbookDocs || withGtkDoc) [
> -      "devdoc"
> +    ++ lib.optionals withDocbookDocs [

Would you be happy if I just squashed those two commits together?
