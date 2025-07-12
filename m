From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: add sysupdated
Date: Sat, 12 Jul 2025 19:08:29 +0000
Message-ID: <424101.rc2202876387@nixpkgs.nixlore.dev>
In-Reply-To: <424101.patch.996cc69171d4@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev> <424101.patch.996cc69171d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101#discussion_r2202876387
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -11,7 +11,11 @@ let
>  
>    format = pkgs.formats.ini { listToValue = toString; };
>  
> -  definitionsDirectory = utils.systemdUtils.lib.definitions "sysupdate.d" format cfg.transfers;
> +  # TODO: Switch back to using utils.systemdUtils.lib.definitions once https://github.com/systemd/systemd/pull/38187 is resolved.

How come this is not broken in nixpkgs currently, if following symlinks doesn't work?

This also adds the `.target` extension, fixing the " As of v257, transfer definitions should have the '.transfer' extension." warning. If we switch back, we should ensure this kepts preserved. Can you add a comment about this?
