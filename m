From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sun, 23 Mar 2025 20:50:08 +0000
Message-ID: <386514.rc2009246544@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2009246544
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -191,13 +191,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    name = "gst-plugins-rs-${finalAttrs.version}";
> +    hash = "sha256-ErQ5Um0e7bWhzDErEN9vmSsKTpTAm4MA5PZ7lworVKU=";
> +  };
> +
> +  patches = [
> +    # Disable uriplaylistbin test that requires network access.
> +    # https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/676
> +    ./ignore-network-tests.patch

Can't this be disabled via `disabledTests`, `mesonCheckFlags` or a similar attr, instead of via a patch?

Idk what the meson check hook supports, but most check phase hooks support some kinda `disabledTests` style attribute.
