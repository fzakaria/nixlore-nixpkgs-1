From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Fri, 06 Jun 2025 03:29:06 +0000
Message-ID: <414062.rc2131435615@nixpkgs.nixlore.dev>
In-Reply-To: <414062.rc2130913130@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev> <414062.rc2130913130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#discussion_r2131435615
X-GitHub-Login: ilya-fedin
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

> but according to Github 5.15.1 got released slightly later than 5.15.1

I bet preston ran release scripts simultaneously and the one releasing 5.15.1 has ended later
