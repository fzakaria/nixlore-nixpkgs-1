From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/no-x-libs: fix some gst plugins
Date: Sun, 26 May 2024 11:19:30 +0000
Message-ID: <314428.rc1615163688@nixpkgs.nixlore.dev>
In-Reply-To: <314428.patch.70ec3a3c0f24@nixpkgs.nixlore.dev>
References: <314428@nixpkgs.nixlore.dev> <314428.patch.70ec3a3c0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314428#discussion_r1615163688
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -114,7 +115,7 @@ let
>        "reqwest" # tests hang on darwin
>        "threadshare" # tests cannot bind to localhost on darwin
>        "webp" # not supported on darwin (upstream crate issue)
> -    ] ++ lib.optionals (!gst-plugins-base.glEnabled) [
> +    ] ++ lib.optionals (!gst-plugins-base.glEnabled || withGtkPlugins) [

I think this is a copy-paste error.
```suggestion
    ] ++ lib.optionals (!gst-plugins-base.glEnabled || !withGtkPlugins) [
```
