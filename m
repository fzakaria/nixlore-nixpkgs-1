From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 15:38:17 +0000
Message-ID: <276866.rc1459217987@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459217987
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +        partOf = [ "bupstash-${name}.target" ];
> +        requiredBy = [ "bupstash-${name}.target" ];
> +
> +        script = job.preHook;
> +
> +        serviceConfig = {
> +          # Prevents the unit to run multiple times before the postHook has finished
> +          RemainAfterExit = true;

This requires the unit to be stopped after the posthook has run, because otherwise it will only ever be run once per boot.
