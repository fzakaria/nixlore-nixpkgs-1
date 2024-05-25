From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/no-x-libs: fix some gst plugins
Date: Sat, 25 May 2024 02:22:16 +0000
Message-ID: <314428.rc1614250421@nixpkgs.nixlore.dev>
In-Reply-To: <314428.patch.70ec3a3c0f24@nixpkgs.nixlore.dev>
References: <314428@nixpkgs.nixlore.dev> <314428.patch.70ec3a3c0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314428#discussion_r1614250421
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -120,6 +121,11 @@ let
>        "livesync"
>        "fallbackswitch"
>        "togglerecord"
> +    ] ++ lib.optionals (!withGtkPlugins) [
> +      "fallbackswitch"
> +      "gtk4"
> +      "livesync"
> +      "togglerecord"

Couldn't this be merged with the conditon above to `!gst-plugins-base.glEnabled || !withGtkPlugins` as they contain the same four entries.
