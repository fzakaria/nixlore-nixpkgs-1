From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Thu, 03 Oct 2024 05:34:51 +0000
Message-ID: <331580.rc1785652974@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1785307028@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1785307028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1785652974
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -115,6 +113,11 @@ in
>          [README](https://github.com/rfjakob/earlyoom#notifications) and
>          [the man page](https://github.com/rfjakob/earlyoom/blob/master/MANPAGE.md#-n-pathtoscript)
>          for details.
> +
> +        WARNING: earlyoom is running in a sandbox with ProtectSystem="strict"
> +        by default, so filesystem write is also prohibited for the hook.
> +        If you wan to change these protection rules, override the systemd
> +        service via `systemd.services.earlyoom.serviceConfig.ProtectSystem`.

Fixed. I added a note to incompatibility section in case of users are already relying on weak sandboxing.
