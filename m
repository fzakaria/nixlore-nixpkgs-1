From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 17:23:00 +0000
Message-ID: <276866.rc1459392232@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459392232
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +              };
> +
> +              keyCommand = mkOption {
> +                type = nullOr str;
> +                default = null;
> +                description = ''
> +                  A command to run that must print the key data, can be used instead of `job.key`
> +                  to fetch the key from arbitrary locations such as the network or other secret storage.

```suggestion
                  Run a command that prints the key to stdout. Mutually exclusive with the `key` option.
                  Useful to retrieve the key from password managers.
```

The structure (contract, limitations, example) is good, the wording of the sentences could be simpler and more on point.

Wondering if we can reference other options through a link?
