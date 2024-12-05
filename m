From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:11:07 +0000
Message-ID: <353651.rc1871666606@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871646601@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871646601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871666606
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +          "@privileged"
> +          "@keyring"
> +          "@ipc"
> +        ];
> +        SystemCallErrorNumber = "EPERM";
> +
> +        StateDirectory = "conduwuit";
> +        StateDirectoryMode = "0700";

This is intentional so you can let group members access the socket but not conduwuit's data.
