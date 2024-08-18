From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 21:09:02 +0000
Message-ID: <335625.rc1721056810@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721056810
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,122 @@
> [...]
> +        Managers like GDM, to allow starting the UWSM managed session.
> +      '';
> +      type = lib.types.attrsOf (
> +        lib.types.submodule (
> +          { ... }:
> +          {
> +            options = {
> +              compositorPrettyName = lib.mkOption {

IMO we could drop the `compositor` prefix since it's already present in `waylandCompositors`.
