From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: Fix `installedTests`
Date: Fri, 27 Sep 2024 07:31:24 +0000
Message-ID: <344743.rc1778149162@nixpkgs.nixlore.dev>
In-Reply-To: <344743.patch.f6d072471727@nixpkgs.nixlore.dev>
References: <344743@nixpkgs.nixlore.dev> <344743.patch.f6d072471727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344743#discussion_r1778149162
X-GitHub-Login: jtojnar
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

Should these really be using xdg-desktop-portal-gtk? I thought the tests were mostly self-contained. At a quick grep, I do not see any relevant mentions of gtk in the upstream source either.
