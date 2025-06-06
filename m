From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Fri, 06 Jun 2025 00:59:13 +0000
Message-ID: <414062.rc2131187125@nixpkgs.nixlore.dev>
In-Reply-To: <414062.rc2130913130@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev> <414062.rc2130913130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#discussion_r2131187125
X-GitHub-Login: dtomvan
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

I've talked about it on their [development telegram group](https://t.me/tdesktop_contributions), no response yet (they tend to be quick but I guess not this time). [3] Might file one tomorrow.

I don't know wether or not `kimageformats` is required like this, but the idea was to only need `kimageformats` and not its transitive deps. [1] [4]

> For NixOS (and generally any distro that could specify a runtime dependency + having kimageformats built with all three), I would recommend passing kimageformats rather than libavif/libheif/libjxl

[2] (@ilya-fedin, they are in this thread already, they might be able to clarify a bit better)

Also, they seem to be doing something weird with their releases. They released 5.15.1 and 5.15.2 in quick succession, but according to Github 5.15.1 got released slightly later than 5.15.2... [5]

[1] https://t.me/tdesktop_contributions/65878
[2] https://t.me/tdesktop_contributions/65879
[3] https://t.me/tdesktop_contributions/65883
[4] https://github.com/desktop-app/cmake_helpers/commit/c0608b65b60d52dabbd78ff0752bb9e317c55251
[5] https://github.com/telegramdesktop/tdesktop/releases
