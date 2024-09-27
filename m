From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: Fix `installedTests`
Date: Fri, 27 Sep 2024 15:57:22 +0000
Message-ID: <344743.rc1778845520@nixpkgs.nixlore.dev>
In-Reply-To: <344743.rc1778149162@nixpkgs.nixlore.dev>
References: <344743@nixpkgs.nixlore.dev> <344743.rc1778149162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344743#discussion_r1778845520
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/xdg-desktop-portal.nix b/nixos/tests/installed-tests/xdg-desktop-portal.nix
> @@ -3,7 +3,25 @@
> [...]
> +  # Red herring
> +  # Failed to load RealtimeKit property: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.RealtimeKit1 was not provided by any .service files
> +  # Maybe a red herring, enabling PipeWire doesn't fix the location test.
> +  # Failed connect to PipeWire: Couldn't connect to PipeWire
> +  testConfig = {
> +    xdg.portal = {
> +      enable = true;
> +      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

Indeed it's not necessary, I added it when trying to get it to work and didn't think to remove it and test if it still works.
