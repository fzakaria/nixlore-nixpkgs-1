From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Mon, 12 Feb 2024 20:23:16 +0000
Message-ID: <276866.rc1486731433@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476879138@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476879138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1486731433
X-GitHub-Login: mweinelt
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

I'm torn on the `writablePaths` idea, given that issue. This mostly affects backups to local storage, for which I would highly recommend going with explicit user/group settings, because otherwise uid/gid won't be stable, and reasonable permissions on the parent directory.

Please read through the other points that were made and let's discuss the details.

> Not sure about the name of uri and command, although I see that path instead of uri would be equally confusing. Maybe it will suffice to document that these map to the BUPSTASH_REPOSITORY and BUPSTASH_REPOSITORY_COMMAND env variables.

i think this is one of the more important points, and going back to something simpler is the solution:

```nix
# BUPSTASH_REPOSITORY
repositories = mkOption {
  type = listOf str;
  default = [];
};

repositoryCommands = mkOption {
  type = listOf str;
  default = [];
}
```

This makes the fewest assumptions and offers the highest customizability, and requires no further escape hatches.
