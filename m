From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: better way to install kio5 plugins
Date: Tue, 09 Apr 2024 09:03:23 +0000
Message-ID: <302758.rc1557266357@nixpkgs.nixlore.dev>
In-Reply-To: <302758.patch.f18f62d23af7@nixpkgs.nixlore.dev>
References: <302758@nixpkgs.nixlore.dev> <302758.patch.f18f62d23af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302758#discussion_r1557266357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -170,7 +170,17 @@ in {
> [...]
> -        (pkgs.plasma5Packages.kio.override { withKcms = false; })
> +        (
> +          # Only symlink the KIO plugins, so we don't accidentally pull any services
> +          # like KCMs or kcookiejar
> +          let
> +            kioPluginPath = "${pkgs.plasma5Packages.qtbase.qtPluginPrefix}/kf5/kio";
> +            inherit (pkgs.plasma5Packages) kio;
> +          in pkgs.runCommand "kio-plugins-only" {} ''

```suggestion
          in pkgs.runCommand "plasma5-kio-plugins-only" {} ''
```
