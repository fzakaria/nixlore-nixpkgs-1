From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Wed, 18 Dec 2024 21:23:08 +0000
Message-ID: <332319.rc1890853804@nixpkgs.nixlore.dev>
In-Reply-To: <332319.rc1890763740@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev> <332319.rc1890763740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#discussion_r1890853804
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/borgbackup.nix b/nixos/tests/borgbackup.nix
> @@ -69,6 +71,7 @@ in {
>              yearly = 5;
>            };
>            exclude = [ "*/${excludeFile}" ];
> +          extraCreateArgs = [ "--exclude-caches" "--exclude-if-present" ".nobackup" ];

Agreed. I will change `.nobackup` to `.dont backup`
