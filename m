From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 19:54:11 +0000
Message-ID: <424464.rc3089005586@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089005586
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -29,6 +34,33 @@ in
> [...]
> +      finalPackage = mkOption {
> +        type = package;
> +        readOnly = true;
> +        default = cfg.package.override {
> +          inherit (cfg) plugins;
> +        };
> +        defaultText = "with config.services.navidrome; package.plugins = cfg.plugins";
> +        description = "The base navidrome package with plugins build inside of it.";

```suggestion
        description = "The final navidrome package including all selected plugins.";
```
