From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Wed, 29 Jan 2025 16:34:23 +0000
Message-ID: <372979.rc1934220651@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1933733372@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1933733372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1934220651
X-GitHub-Login: r-vdp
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

There's `nixos/tests/ssh-keys.nix` which has predefined SSH keys for tests that you can reuse.

It's not mandatory, but I do think it keeps things a bit tidier if we don't have random hard-coded keys all over the place.
