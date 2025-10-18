From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 07:21:04 +0000
Message-ID: <424464.rc2441731984@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2441731984
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +51,7 @@ in
>                description = "Enable anonymous usage data collection, see <https://www.navidrome.org/docs/getting-started/insights/> for details.";
>                type = bool;
>              };
> +            Plugins.Enabled = mkEnableOption "Enable running plugins";

Would it be possible to add `plugins` to `passthru` in the package, so that we could enable this dynamically? I don't think it even needs to be declared as an option at that point, you could just set the following in the `config`

```nix
  services.navidrome.settings.Plugins.Enabled = lib.mkDefault (cfg.package.plugins != [ ]);
```
