From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: add programs entry for enabling nautilus integration
Date: Sat, 05 Jul 2025 15:16:06 +0000
Message-ID: <416710.rc2187363550@nixpkgs.nixlore.dev>
In-Reply-To: <416710.patch.578f52cc33e8@nixpkgs.nixlore.dev>
References: <416710@nixpkgs.nixlore.dev> <416710.patch.578f52cc33e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416710#discussion_r2187363550
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/packet.nix b/nixos/modules/programs/packet.nix
> @@ -0,0 +1,22 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.programs.packet;
> +in
> +{
> +  options = {
> +    programs.packet.enable = lib.mkEnableOption "the Packet Quick Share client for Linux";

Ideally the option name and/or the option's description would convey that this only works with Gnome Files (nautilus).

On their own, _"packet"_ or _"quick share client for Linux"_ make it sound like a generic tool that _isn't_ tightly coupled to any specific DE or file manager.
