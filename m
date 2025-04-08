From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 08 Apr 2025 18:30:29 +0000
Message-ID: <370444.rc2033818230@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2033818230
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

If I understand correctly, this script may be run on the deployer host, which can be a different platform.

```suggestion
  generate-vars = deployerPkgs: deployerPkgs.writeShellApplication {
```

It is then up to the caller to pass a suitable `pkgs` instance that works for the deployer host.

EDIT: this is of course not the complete solution because the script contents still refer to `pkgs`. Use a separate file and `callPackage` to avoid a footgun.

```suggestion
  generate-vars = { deployerPkgs }: deployerPkgs.callPackage ./generate-vars.nix { inherit cfg; };
```
