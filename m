From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 19:56:19 +0000
Message-ID: <424464.rc3089016285@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089016285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +83,21 @@ in
> [...]
> +                description = "Enable plugins in navidrome (auto-enable if plugins array has plugins)";
> +              };
> +              Folder = mkOption {
> +                default = "${cfg.finalPackage}/share/plugins";
> +                description = "The folder containing navidrome plugins.";
> +                readOnly = true;
> +                type = str;
> +                defaultText = literalExpression ''"''${finalpackage}/share/plugins"'';

```suggestion
                defaultText = literalExpression ''$${config.services.navidrome.finalPackage}/share/plugins";
```
