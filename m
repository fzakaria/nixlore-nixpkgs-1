From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:39:15 +0000
Message-ID: <307068.rc1676906383@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676906383
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -112,6 +114,7 @@ let
>        "sleep.target"
>        "hybrid-sleep.target"
>        "systemd-hibernate.service"
> +      "systemd-hibernate-clear.service"

From the release notes:

> A tiny new service `systemd-hibernate-clear.service` has been added which clears hibernation information from the HibernateLocation EFI variable, in case the resume device is gone. Normally, this variable is supposed to be cleaned up by the code that initiates the resume from hibernation image. But when the device is missing and that code doesn't run, this service will now do the necessary work, ensuring that no outdated hibernation image information remains on subsequent boots.

See also https://www.freedesktop.org/software/systemd/man/latest/systemd-hibernate-resume.service.html
