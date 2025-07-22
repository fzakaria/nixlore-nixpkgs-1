From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Tue, 22 Jul 2025 06:17:23 +0000
Message-ID: <357480.rc2221342224@nixpkgs.nixlore.dev>
In-Reply-To: <357480.patch.3eeb7ad06ae1@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev> <357480.patch.3eeb7ad06ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#discussion_r2221342224
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -0,0 +1,242 @@
> [...]
> +            };
> +
> +            battery_detection = lib.mkEnableOption "battery detection" // {
> +              default = true;
> +            };
> +          };
> +        };
> +        default = { };

```suggestion
        default = {
          default = "balanced";
          battery_detection = true;
        };
        description = "The default PPD profile";
```
Add [default value](https://github.com/redhat-performance/tuned/blob/master/tuned/ppd/ppd.conf) and description. Without description, the evaluation fails.
