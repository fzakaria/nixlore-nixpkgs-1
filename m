From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Mon, 05 Feb 2024 08:24:59 +0000
Message-ID: <276866.rc1477812846@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476879138@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476879138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1477812846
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

To remove the `writablePaths` option, we could explicitely disallow setting `createRepository` to true when the repository is a local one, and telling the user to create it first (as it is a local one, running `bupstash-init` is quite trivial), what do you think @mweinelt @piegamesde ?
