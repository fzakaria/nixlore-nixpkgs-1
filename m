From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Wed, 18 Dec 2024 19:52:53 +0000
Message-ID: <332319.rc1890763740@nixpkgs.nixlore.dev>
In-Reply-To: <332319.patch.29aa091dbee4@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev> <332319.patch.29aa091dbee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#discussion_r1890763740
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/borgbackup.nix b/nixos/tests/borgbackup.nix
> @@ -69,6 +71,7 @@ in {
>              yearly = 5;
>            };
>            exclude = [ "*/${excludeFile}" ];
> +          extraCreateArgs = [ "--exclude-caches" "--exclude-if-present" ".nobackup" ];

I suppose to correctly test the feature the arguments should contain spaces or shell special characters
