From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Mon, 03 Jun 2024 09:32:46 +0000
Message-ID: <316168.rc1624116653@nixpkgs.nixlore.dev>
In-Reply-To: <316168.rc1623645484@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.rc1623645484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1624116653
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -1,5 +1,22 @@
>  import ../make-test-python.nix (
> -  { pkgs, lib, ... }: {
> +  { pkgs, lib, ... }:

Strangely, this binary does not get linked into `/etc/systemd/user-generators` :thinking: 

EDIT: or maybe this is the desired behavior as I see `pkgs.systemd` is not added to `systemd.packages`.
