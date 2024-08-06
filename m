From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Use native DNS resolver
Date: Tue, 06 Aug 2024 08:48:02 +0000
Message-ID: <329114.rc1705157449@nixpkgs.nixlore.dev>
In-Reply-To: <329114.patch.6c6fb1480cf7@nixpkgs.nixlore.dev>
References: <329114@nixpkgs.nixlore.dev> <329114.patch.6c6fb1480cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329114#discussion_r1705157449
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -19,7 +19,7 @@ buildGoModule rec {
>      "-X github.com/derailed/k9s/cmd.date=1970-01-01T00:00:00Z"
>    ];
>  
> -  tags = [ "netgo" ];
> +  tags = [ "netcgo" ];

This only happens on Darwin?

From time to time I use it behind a VPN, but mostly with public DNS, so I am not sure if it's reproducible on Linux.

Maybe an if for Darwin platform will be better?

If I remember correctly, there are a few problems with k9s and CGO.
