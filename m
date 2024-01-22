From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Mon, 22 Jan 2024 23:06:56 +0000
Message-ID: <282795.rc1462530920@nixpkgs.nixlore.dev>
In-Reply-To: <282795.patch.b5b437ef5e5a@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.patch.b5b437ef5e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462530920
X-GitHub-Login: ElvishJerricco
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

why the change from goss to systemd-journald?
