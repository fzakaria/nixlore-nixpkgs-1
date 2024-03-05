From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Tue, 05 Mar 2024 16:04:20 +0000
Message-ID: <293251.rc1513091784@nixpkgs.nixlore.dev>
In-Reply-To: <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev> <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#discussion_r1513091784
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -219,6 +219,9 @@ let
>        # (we currently package 1.26 in Nixpkgs while Chromium bundles 1.21):
>        # Source: https://bugs.chromium.org/p/angleproject/issues/detail?id=7582#c1
>        ./patches/angle-wayland-include-protocol.patch
> +      # Chromium reads initial_preferences from its own executable directory
> +      # This patch modifies it to read /etc/chromium/initial_preferences
> +      ./patches/chromium-initial-prefs.patch

Due to the way how `electron` from source builds in nixpkgs depend on and reuse this `chromium` derivation, this addition to the `patches` list triggers not only a rebuild of `chromium` and `ungoogled-chromium`, but also to all `electron` builds and everything that depends on that.

This is fine and just something I wanted to note.
