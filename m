From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: Fix fwupd-refresh service
Date: Mon, 13 Nov 2023 14:14:39 +0000
Message-ID: <266598.rc1391171448@nixpkgs.nixlore.dev>
In-Reply-To: <266598.patch.4587db727986@nixpkgs.nixlore.dev>
References: <266598@nixpkgs.nixlore.dev> <266598.patch.4587db727986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266598#discussion_r1391171448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -187,13 +187,18 @@ in {
>        # fwupd-refresh expects a user that we do not create, so just run with DynamicUser
>        # instead and ensure we take ownership of /var/lib/fwupd
>        services.fwupd-refresh.serviceConfig = {
> -        DynamicUser = true;

This could probably be made to work with some more options but I personally find this super hard to debug and get to work so I can totally understand if people just ditch it for a normal user.
