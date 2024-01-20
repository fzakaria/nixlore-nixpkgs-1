From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sat, 20 Jan 2024 00:55:39 +0000
Message-ID: <276866.rc1460101654@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1459217987@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1459217987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1460101654
X-GitHub-Login: Tom-Hubrecht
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

When `postHook` is also defined, the `ExecStopPost` will kill the prehook, and if `postHook` is empty, then a dummy posthook unit will be created, whose only action is to stop the prehook.
