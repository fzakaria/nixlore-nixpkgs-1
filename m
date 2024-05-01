From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nextcloud-update-db.service, nextcloud-cron isn't oneshot
Date: Wed, 01 May 2024 14:17:28 +0000
Message-ID: <308291.rc1586346549@nixpkgs.nixlore.dev>
In-Reply-To: <308291.patch.5ef467d6f5f4@nixpkgs.nixlore.dev>
References: <308291@nixpkgs.nixlore.dev> <308291.patch.5ef467d6f5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308291#discussion_r1586346549
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -997,7 +998,6 @@ in {
>            after = [ "nextcloud-setup.service" ];
>            environment.NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
>            serviceConfig = {
> -            Type = "oneshot";

Shouldn't the type be set to `exec` instead of `simple` ?

>The exec type is similar to simple, but the service manager will consider the unit started immediately after the main service binary has been executed. The service manager will delay starting of follow-up units until that point. (Or in other words: simple proceeds with further jobs right after fork() returns, while exec will not proceed before both fork() and execve() in the service process succeeded.) Note that this means systemctl start command lines for exec services will report failure when the service's binary cannot be invoked successfully (for example because the selected User= doesn't exist, or the service binary is missing).
