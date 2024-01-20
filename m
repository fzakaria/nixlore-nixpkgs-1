From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sat, 20 Jan 2024 00:29:29 +0000
Message-ID: <276866.rc1460080871@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1459248118@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1459248118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1460080871
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +                  )
> +                );
> +                default = [ ];
> +                description = "List of repositories to backup to.";
> +              };
> +
> +              tags = mkOption {
> +                type = attrsOf str;

Sadly we need to check that the keys are following the regex, so `strMatching` will not help us here, one option would be to add assertions
