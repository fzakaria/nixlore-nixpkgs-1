From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:26:29 +0000
Message-ID: <285660.rc1475364860@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475364860
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,27 @@
> [...]
> +in
> +
> +{
> +
> +  options.programs.xppen = {
> +    package = mkPackageOption pkgs "xppen" { };
> +
> +    enable = mkEnableOption (lib.mdDoc "XPPen PenTablet application");

nit: I don't think there's any hard rules here, but the `enable` option tends to come on top in most modules, as a sort of unnamed convention.

```suggestion
    enable = mkEnableOption (lib.mdDoc "XPPen PenTablet application");
    package = mkPackageOption pkgs "xppen" { };
```
