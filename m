From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 09 May 2025 09:17:04 +0000
Message-ID: <370444.rc2081281213@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc2033818230@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc2033818230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2081281213
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +    hidden = "read -sr prompt_value";
> +    line = "read -r prompt_value";
> +    multiline = ''
> +      echo 'press control-d to finish'
> +      prompt_value=$(cat)
> +    '';
> +  };
> +  generate-vars = pkgs.writeShellApplication {

usually we overwrite pkgs of the system where the vars are defined if the caller architecture is different from the target systems architecture, since this also supports string context references to pkgs and the vars definitons want to live next to the service definitions.
