From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: add meta.mainProgram
Date: Wed, 24 Apr 2024 11:14:32 +0000
Message-ID: <306491.rc1577713268@nixpkgs.nixlore.dev>
In-Reply-To: <306491.rc1577653554@nixpkgs.nixlore.dev>
References: <306491@nixpkgs.nixlore.dev> <306491.rc1577653554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306491#discussion_r1577713268
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
> @@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = licenses.mit;
>      maintainers = with maintainers; [ afldcr Br1ght0ne moni ckie ];
> +    mainProgram = "polybar";

My original reasoning was that a user would want to `nix run` the bar itself to try out a config.

On one hand, if a person is already using Polybar, they might have it installed (via `systemPackages` or `home.packages`) and already have `polybar-msg` (which is useless if no polybar is running).

On the other hand, if they have a different bar (xmobar, yabar, or a builtin bar, like in DWM or Qtile) and would like to try Polybar out, I think for them `polybar` being `mainProgram` would be more useful.

The only reason for `mainProgram = "polybar-msg"` that I see is if a person is running a systemd service for Polybar and doesn't have it in PATH.
