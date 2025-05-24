From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 13:24:09 +0000
Message-ID: <404045.rc2105817941@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105817941
X-GitHub-Login: eljamm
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

I have an addon [FlexibleGrading](https://github.com/eljamm/nixpkgs/commit/6148e71572f2cd30822261a3c4c87fe7b2b48124) that's trying to update its config (a lot). I followed the message's URL to `with-addons.nix` and configured  it (which works), but the message still pops up, which gets a bit annoying.

Could this message only be triggered once per addon, maybe? or alternatively make this configurable as well, to either silence it by a global switch or on a per-addon basis.
