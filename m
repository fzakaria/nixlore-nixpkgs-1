From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Fri, 19 Jul 2024 18:28:16 +0000
Message-ID: <328472.rc1684805907@nixpkgs.nixlore.dev>
In-Reply-To: <328472.patch.3d3499c72cc0@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.patch.3d3499c72cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1684805907
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -36,6 +37,65 @@ in
> [...]
> +        default = {};
> +        type = types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            APIKey = mkOption {
> +              type = types.outOfBand;
> +              description = "Path to api key secret file.";
> +            };

The "file" part of the option should be taken care of by `lib.outOfBand`?

```suggestion
            APIKey = mkOption {
              type = types.outOfBand;
              description = "Secret API Key.";
            };
```
