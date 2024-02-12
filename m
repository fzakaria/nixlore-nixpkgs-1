From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 16:27:46 +0000
Message-ID: <284507.rc1486448093@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1486430404@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1486430404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486448093
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +        ExecStart = let
> +          script = (pkgs.writeScriptBin "nvidia-cdi-generator"
> +            (import ./cdi-generate.nix { inherit config pkgs; })); in (lib.getExe script);
> +        ExecStop = let
> +          script = pkgs.writeScriptBin "nvidia-cdi-generator-cleanup" ''
> +            #! ${pkgs.runtimeShell}
> +            rm $RUNTIME_DIRECTORY/nvidia-container-toolkit.json
> +          ''; in (lib.getExe script);

I see that it's behaving as you describe, removing it. Not sure what was the condition I was looking at when I had to add it. Anyway...
