From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Mon, 12 Feb 2024 22:53:53 +0000
Message-ID: <276866.rc1486892075@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476879138@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476879138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1486892075
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +              };
> +
> +              repositories = mkOption {
> +                type = attrsOf (
> +                  submodule (
> +                    { config, ... }:
> +                    {
> +                      options = {

I think the highest customizability would be `attrsOf str`, if not, we would still need to find a way to generate a readable name from a command or a path
