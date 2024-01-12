From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 17:28:59 +0000
Message-ID: <276866.rc1450736897@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450736897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,281 @@
> [...]
> +                description = "Commands to run before `bupstash put`.";
> +              };
> +
> +              postStash = mkOption {
> +                type = lines;
> +                default = "";
> +                description = "Commands to run after `bupstash put`.";
> +              };

I think these options drive the lingo adoption too hard, because they are executed before and after `bupstash put`. In the context of a put job, these could just be `preHook` and `postHook`, which signifies that the enduser can hook into the execution at defined times.

```suggestion
              preHook = mkOption {
                type = lines;
                default = "";
                description = "Commands to run before `bupstash put`.";
              };

              postHook = mkOption {
                type = lines;
                default = "";
                description = "Commands to run after `bupstash put`.";
              };
```
