From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: add sysupdated
Date: Tue, 15 Jul 2025 16:04:38 +0000
Message-ID: <424101.rc2207928496@nixpkgs.nixlore.dev>
In-Reply-To: <424101.rc2202876387@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev> <424101.rc2202876387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101#discussion_r2207928496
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

There is a codepath that allows for falling back to looking for ".conf" files (https://github.com/systemd/systemd/blob/f6c81cc80537c207709edd853777c1ba92284bb5/src/sysupdate/sysupdate.c#L238), however the newer `updatectl`/`systemd-sysupdated` stuff doesn't take this codepath.
