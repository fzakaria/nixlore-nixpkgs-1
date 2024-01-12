From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 16:34:34 +0000
Message-ID: <276866.rc1450681993@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450681993
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,281 @@
> [...]
> +    server = {
> +      enable = mkEnableOption "a bupstash server";
> +      package = mkOption {
> +        type = package;
> +        default = pkgs.bupstash;
> +        defaultText = literalExpression "pkgs.bupstash";
> +        description = "The remote bupstash package used for backups.";
> +      };

I think having another package option here is confusing, since the server only uses this one, but `services.bupstash.package` has a bigger scope and is likely more discoverable.

```suggestion
```
