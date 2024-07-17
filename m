From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: refactor
Date: Wed, 17 Jul 2024 09:33:08 +0000
Message-ID: <327099.rc1680743366@nixpkgs.nixlore.dev>
In-Reply-To: <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
References: <327099@nixpkgs.nixlore.dev> <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327099#discussion_r1680743366
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -25,210 +69,260 @@ let
> [...]
> +
> +
> +          # This is the maximum number of FD's that will be available.  Upon startup this
> +          # is read by the control files and ulimit is called.  Uncomment and use a
> +          # reasonable value for your setup if you are expecting a large number of peers
> +          # in say BGP.
> +          #
> +          #MAX_FDS=1024

systemd already limits this. Larger values than in systemd service definition will have no effect I guess. Upstream has this definition when systemd is not used I guess.
