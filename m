From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 23:52:28 +0000
Message-ID: <276866.rc1476879138@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476879138
X-GitHub-Login: piegamesde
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

I'm sorry for the back and forth, but this section will require a bit of rework. My proposal:

- The `ssh` kind has a low value/complexity ratio in my eyes. I'd rather like to not have it and tell users in the documentation to use `ssh` commands or `ssh://` URIs.
- Then the `kind` option can be removed, by simply using `uri` and `command` exclusively and default null values. (Agreed that this is not great code wise, but I think better than exposing a `type` option to the Nix users, as this is not really that common in NixOS.)
- Not sure about the name of `uri` and `command`, although I see that `path` instead of `uri` would be equally confusing. Maybe it will suffice to document that these map to the `BUPSTASH_REPOSITORY` and `BUPSTASH_REPOSITORY_COMMAND` env variables.
- I'm not sure how important per-repo CLI flags are and would propose to remove `enableSendLog`.
- Maybe rename `writePaths` into `writablePaths` or something like that. Also, what's the use-case for specifying any paths beyond the repository path? Maybe this option could be removed as well.
