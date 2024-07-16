From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:39:37 +0000
Message-ID: <326372.rc1679240682@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1679239834@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1679239834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679240682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +
> +      package = mkPackageOption pkgs "Gotenberg" { default = [ "gotenberg" ]; };
> +
> +      # Users can override these if they need to(ungoogled-chromium, different LO version, etc)
> +      # Don't allow setting the qpdf, pdftk, or unoconv paths, as those are very stable
> +      # and there's only one version of each.
> +      libreofficePackage = mkPackageOption pkgs "LibreOffice" { default = [ "libreoffice" ]; };
> +      chromiumPackage = mkPackageOption pkgs "Chromium" { default = [ "chromium" ]; };

```suggestion
      libreofficePackage = mkPackageOption pkgs "libreoffice" { };
      chromiumPackage = mkPackageOption pkgs "chromium" { };
```
