From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 06 Nov 2025 16:47:09 +0000
Message-ID: <424464.rc2499858638@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2499858638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -27,7 +30,20 @@ in
>  
>        enable = mkEnableOption "Navidrome music server";
>  
> -      package = mkPackageOption pkgs "navidrome" { };

mkPackageOption allows adding an example in the attrset.

```suggstion
      package = mkPackageOption pkgs "navidrome" {
        example = literalExpression ''
          pkgs.navidrome.override {
            plugins = with pkgs.navidromePlugins; [
              wikimedia
              coverartarchive
            ];
          }
        '';
      };
```
