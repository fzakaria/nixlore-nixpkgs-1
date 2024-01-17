From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:11:20 +0000
Message-ID: <276866.rc1455817054@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453697011@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453697011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455817054
X-GitHub-Login: mweinelt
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

How about `createRepository`? It more clearly paints the picture, that what will happen, once enabled, is the creation of the repository.
