From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sun, 23 Mar 2025 22:15:25 +0000
Message-ID: <386514.rc2009271276@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2009246544@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2009246544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2009271276
X-GitHub-Login: jtojnar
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

Unfortunately, not. Meson [does not currently support that](https://github.com/mesonbuild/meson/issues/6999). And even if it did, there is only a [single test delegated to cargo](https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/blob/47ea36be9d58d06d83e41116ae263e9aef9b2348/meson.build#L730-741).
