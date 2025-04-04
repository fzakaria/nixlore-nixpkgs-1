From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Fri, 04 Apr 2025 15:38:44 +0000
Message-ID: <391574.rc2029050426@nixpkgs.nixlore.dev>
In-Reply-To: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2029050426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -112,7 +112,7 @@ in
>        serviceConfig.ExecStart = [
>          ""
>          ''
> -          ${pkgs.kmscon}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --seats=seat0 --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
> +          ${pkgs.kmscon}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --no-switchvt --no-drm --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}

```suggestion
          ${pkgs.kmscon}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --no-drm --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
```
