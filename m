From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 14:08:51 +0000
Message-ID: <349198.rc1822722529@nixpkgs.nixlore.dev>
In-Reply-To: <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev> <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#discussion_r1822722529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,527 @@
> [...]
> +      HfiLpmEnable = {
> +        default = false;
> +        description = ''
> +          Specifies if the HFI monitor can capture HFI hints for LPM.
> +        '';
> +
> +        type = with lib.types; bool;
> +      };

```suggestion
      HfiLpmEnable = {
        type = lib.types.bool;
        default = false;
        description = ''
          Specifies if the HFI monitor can capture HFI hints for LPM.
        '';
      };
```
we shouldn't use with lib here
