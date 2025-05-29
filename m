From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 04:08:43 +0000
Message-ID: <404045.rc2113132545@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105817941@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105817941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113132545
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/with-addons.nix b/pkgs/games/anki/with-addons.nix
> @@ -0,0 +1,107 @@
> [...]
> +          )
> +
> +        def addon_tried_to_write_config(module: str, conf: dict) -> None:
> +          message_box = QMessageBox(
> +            QMessageBox.Icon.Warning,
> +            "NixOS Info",
> +            (f"The add-on module: \"{module}\" tried to update its config.
> "

Ideally, add-ons should be fixed to not unnecessarily write to the config. Not silently ignoring config changes is one of the ways I'm addressing concerns Anki's main developer had.
With this add-on in particular, the issue seems to be that it tries to save the config after a variety of events as part of `remember_zoom_level`. Setting `remember_zoom_level = false` in your config should fix it.
