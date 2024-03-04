From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Mon, 04 Mar 2024 09:02:18 +0000
Message-ID: <292873.rc1510808797@nixpkgs.nixlore.dev>
In-Reply-To: <292873.rc1510081939@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.rc1510081939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510808797
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +          A model can be manually downloaded leaving this option false with a
> +          command like the following
> +
> +          > TABBY_ROOT=/var/lib/tabby tabby download --model TabbyML/StarCoder-1B
> +        '';
> +      };
> +      acceleration = lib.mkOption {

I added some defaulting of the acceleration type in the presence of either `rocmSupport or cudaSupport` on `nixpkgs.config`. Even with that defaulting I have left `acceleration` as a service and package configuration value to handle the case when both of the above are present, as we can't make a clear decision and we do have to pick a single option. See this comment I've added to the code where the `llama-cpp` package is overriden.

https://github.com/NixOS/nixpkgs/pull/292873/commits/274d9b9ed96d4b32fa5173827814daaac914fa6e#diff-abdbe2b562428d2ed485d33ee478cf9e126faae74d5cc60b48284c7c254ddf33R86
