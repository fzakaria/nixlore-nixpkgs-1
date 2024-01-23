From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 01:55:47 +0000
Message-ID: <282795.rc1462637279@nixpkgs.nixlore.dev>
In-Reply-To: <282795.rc1462530920@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.rc1462530920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462637279
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/goss.nix b/nixos/tests/goss.nix
> @@ -28,7 +28,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
>          };
>          group.root.exists = true;
>          kernel-param."kernel.ostype".value = "Linux";
> -        service.goss = {
> +        service."systemd-journald" = {

The shape of the failure is goss reporting that some service is not running. journald should be started very very early and is definitely enabled, so this was trying to make the whole thing more deterministic, in case systemd didn't acknowledge goss as running or something. Nevertheless it *still* would fail without the sleep.

This makes absolutely no sense, because the monitor here is simply invoking systemctl, which, I simply have no idea why it is not working, basically, and why it fixes itself later in boot. This change and the delay should be enough to make this not happen anymore, but I have no idea why it was happening in the first place. https://github.com/goss-org/goss/blob/4e36e8fb52d999e418be7d72f14bad1bfbd65737/system/service_systemd.go#L75

AFAICT this is not my regression, and it at best just exposes a test that was flakey for bizarre reasons already.
