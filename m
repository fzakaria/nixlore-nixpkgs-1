From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Wed, 29 Jan 2025 11:43:33 +0000
Message-ID: <372979.rc1933733372@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1933733372
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-ssh-proxy.nix b/nixos/tests/systemd-ssh-proxy.nix
> @@ -0,0 +1,82 @@
> [...]
> +  config,
> +  ...
> +}:
> +# This tests that systemd-ssh-proxy and systemd-ssh-generator work correctly with:
> +# - a local unix socket on the same system
> +# - a vsock socket inside a vm
> +let
> +  privateKey = pkgs.writeText "id_ed25519" ''

For better or worse: We do ship a ssh key pair in nixos/modules/profiles/keys now. Originally added for the ´nix-builder-vm` profile, but I don't think it would hurt to re-use it here as both seem to fulfill similar use cases?
