From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 17:10:57 +0000
Message-ID: <301865.rc1554017884@nixpkgs.nixlore.dev>
In-Reply-To: <301865.rc1553962685@nixpkgs.nixlore.dev>
References: <301865@nixpkgs.nixlore.dev> <301865.rc1553962685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865#discussion_r1554017884
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-sharing/package.nix b/pkgs/by-name/au/audio-sharing/package.nix
> @@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gst_all_1.gstreamer
>      gtk4
>      libadwaita
> +    dbus

This is because `wrapGAppsHook` propagating `dbus`:

```
=> nix why-depends pkgs#wrapGAppsHook pkgs#dbus.dev
/nix/store/96cwp2wv6ygbbs8wf0zr19l2yxvapm50-wrap-gapps-hook
└───/nix/store/irw5pza27z2hz0q5l0kr3r6a2a42hvhy-gtk+3-3.24.41-dev
    └───/nix/store/rhzfjivm61d5ki91kbfy4gsz8dgmizqs-at-spi2-core-2.50.0-dev
        └───/nix/store/i5yfzfynjcgb13f9gsjlyxdhrp1zsyry-dbus-1.14.10-dev

```

Tested locally, builds fine with `wrapGAppsHook` and without `dbus`, but not with `wrapGAppsHook4`.
