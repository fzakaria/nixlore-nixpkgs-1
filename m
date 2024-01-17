From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:02:12 +0000
Message-ID: <276866.rc1455795323@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453697011@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453697011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455795323
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +            partOf = [ "bupstash-${name}.target" ];
> +            wantedBy = [ "bupstash-${name}.target" ];
> +
> +            preStart = ''
> +              # We assume that a repository is already initialized iff its log exists
> +              if [ ! -f "sendlog" ]; then
> +                ${bupstash} init
> +              fi

I used a dedicated file (`.initialized`) and also added the option `autoInit` which when set to `false` (the default) will not try to init the repository
