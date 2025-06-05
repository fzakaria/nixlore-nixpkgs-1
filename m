From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Thu, 05 Jun 2025 23:30:06 +0000
Message-ID: <414062.rc2130913130@nixpkgs.nixlore.dev>
In-Reply-To: <414062.patch.2d4fc12f1e89@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev> <414062.patch.2d4fc12f1e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#discussion_r2130913130
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -98,6 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        (tdlib.override { tde2eOnly = true; })
> +      # even though the last 3 dependencies are already in `kimageformats`,
> +      # because of a logic error in the cmake files, in td 5.15.{1,2} it
> +      # doesn't link when you don't add them explicitly
> +      kimageformats
> +      libavif
> +      libheif
> +      libjxl

Any upstream issue on this?
