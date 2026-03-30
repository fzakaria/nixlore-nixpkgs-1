From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix sudo wheel group requirement
Date: Mon, 30 Mar 2026 15:30:12 +0000
Message-ID: <406038.rc3010568971@nixpkgs.nixlore.dev>
In-Reply-To: <406038.patch.df2cb251e5a8@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev> <406038.patch.df2cb251e5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038#discussion_r3010568971
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -321,6 +327,7 @@ in
>        createHome = true;
>        shell = "${pkgs.bash}/bin/bash";
>        group = "btrbk";
> +      extraGroups = sudoWheel;

Doesn't this give the btrbk process permission to run anything as root?

If so, we go from btrbk being tightly constrained (see `sudoRule`) to it not being constrained at all by default by either sudo or sudo-rs (both default to `%wheel ALL=(ALL:ALL) ` iiuc)

I'm not a security expert but this seems like a dangerous PR to merge. Wondering if there are better alternatives?
