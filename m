From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:43:40 +0000
Message-ID: <390869.rc2000859905@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000578757@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000578757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000859905
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nbfc-linux.nix b/nixos/modules/services/hardware/nbfc-linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = (cfg.configName == null) || (builtins.elem cfg.configName nbfcConfigList);
> +        message = "nbfc-linux: invalid configName: ${cfg.configName}";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ pkgs.nbfc-linux ];

i think it need to be in systempackages for the `nbfc` exe to provided to the userspace? nice to be able to run `nbfc status`
