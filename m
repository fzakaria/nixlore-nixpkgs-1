From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: add sysupdated
Date: Tue, 15 Jul 2025 16:10:31 +0000
Message-ID: <424101.rc2207941052@nixpkgs.nixlore.dev>
In-Reply-To: <424101.rc2202876387@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev> <424101.rc2202876387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101#discussion_r2207941052
X-GitHub-Login: jmbaur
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

Updated TODO to make this note as well about our helper function
