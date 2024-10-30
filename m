From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 14:02:34 +0000
Message-ID: <349198.rc1822709829@nixpkgs.nixlore.dev>
In-Reply-To: <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev> <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#discussion_r1822709829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,527 @@
> [...]
> +          EPP (energy performance preferences) to use in LPM.
> +          Leave as `null` to ignore this setting.
> +
> +          Accepts a value from **0** (favor performance)
> +          to **255** (favor power).
> +        '';
> +
> +        type = with lib.types; nullOr numbers.between 0 255;

```suggestion
      lp_mode_epp = lib.mkOption {
        type = with lib.types; nullOr numbers.between 0 255;
        default = null;
        description = ''
          EPP (energy performance preferences) to use in LPM.
          Leave as `null` to ignore this setting.

          Accepts a value from **0** (favor performance)
          to **255** (favor power).
        '';
```

We should put the 0 to 255 range into the type.
