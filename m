From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 17:40:35 +0000
Message-ID: <276866.rc1453761773@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453761773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +    [
> +      {
> +        name = "bupstash_prehook-${name}";
> +        value = {
> +          description = "Hook to run before the ${name} bupstash backup.";
> +
> +          partOf = [ "bupstash-${name}.target" ];
> +          requiredBy = [ "bupstash-${name}.target" ];

What prevents this unit from being run multiple times, once for each repo, e.g. if repo jobs are started individually?
