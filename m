From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 08 Apr 2025 18:40:05 +0000
Message-ID: <370444.rc2033831129@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc2033818230@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc2033818230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2033831129
X-GitHub-Login: roberth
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

As a test case, you could add `aarch64-darwin` to [this](https://github.com/Lassulus/vars/blob/066dbc738838b79be6bc80b88559cb88e0fffffd/flake.nix#L9-L14) and run the `checks` on darwin.
