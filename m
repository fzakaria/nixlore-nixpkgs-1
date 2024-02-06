From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/armagetronad: Add module with NixOS tests
Date: Tue, 06 Feb 2024 16:20:13 +0000
Message-ID: <263765.rc1480150971@nixpkgs.nixlore.dev>
In-Reply-To: <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
References: <263765@nixpkgs.nixlore.dev> <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263765#discussion_r1480150971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/armagetronad.nix b/nixos/modules/services/games/armagetronad.nix
> @@ -0,0 +1,221 @@
> [...]
> +          options = {
> +            enable = mkEnableOption (lib.mdDoc "armagetronad");
> +            package = lib.mkPackageOptionMD pkgs "armagetronad-dedicated" {
> +              example = ''
> +                pkgs.armagetronad."0.2.9-sty+ct+ap".dedicated
> +              '';
> +              extraDescription = ''
> +                Ensure that you use a derivation whose evaluation contains the path `bin/armagetronad-dedicated`.

```suggestion
                Ensure that you use a derivation which contains the path `bin/armagetronad-dedicated`.
```
It is technically the build not the evaluation
