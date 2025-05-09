From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 09 May 2025 15:51:55 +0000
Message-ID: <370444.rc2081973556@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc2033818230@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc2033818230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2081973556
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

I recommend against that. It blurs the line too much.
- You'll be evaluating a NixOS configuration that "runs on" macOS, which is unexpected. It may work out for you anyway, thanks to laziness, but if vars calls someone's code that reads something from the rest of the NixOS config (accidentally or otherwise), they'll get strange errors like "util-linux is not supported on darwin" or worse.
- Overriding is a code smell.
- Overriding is in general less efficient than evaluating the right thing in one go, especially if it's a NixOS config.

Explicit is good. By making this a proper parameter, readers and module authors have at least an idea of what's going on, and you don't rely on the overriding magic to never hit them in the face.
