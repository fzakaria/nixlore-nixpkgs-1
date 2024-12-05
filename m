From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Thu, 05 Dec 2024 22:21:05 +0000
Message-ID: <352307.rc1872235557@nixpkgs.nixlore.dev>
In-Reply-To: <352307.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
References: <352307@nixpkgs.nixlore.dev> <352307.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352307#discussion_r1872235557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -132,6 +132,27 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
>  So you have to enable them manually with an Extensions application.
>  It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for this on `org.gnome.shell.enabled-extensions`, but that will only influence the default value.
>  
> +## Nautilus Extensions {#sec-gnome-nautilus-extensions}
> +
> +Nautilus extensions can add additional functionality to Nautilus, usually via the right-click menu. Some of these extensions are dynamically loaded from `$NAUTILUS_4_EXTENSIONS_DIR` environment variable, which is automatically set if [](#opt-services.gnome.core-utilities.enable) is true (enabled by default if GNOME is enabled).

[Again](https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1248203385), `NAUTILUS_4_EXTENSIONS_DIR` is an internal implementation detail, which should not be exposed in the user facing docs.
