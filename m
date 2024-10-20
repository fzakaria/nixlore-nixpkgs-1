From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sun, 20 Oct 2024 03:21:36 +0000
Message-ID: <348588.rc1807594877@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1807488016@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1807488016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807594877
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,125 @@
> [...]
> +        "local-fs.target"
> +        "swap.target"
> +      ];
> +      requires = [
> +        "local-fs.target"
> +        "swap.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];

I removed it since there were two entries in `systemctl status swapspace.service` for the documentation field. `Docs: man:swapspace(8) man:swapspace(8)`

forgot to mention that.
