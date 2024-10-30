From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 14:01:20 +0000
Message-ID: <349198.rc1822707274@nixpkgs.nixlore.dev>
In-Reply-To: <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev> <349198.patch.65f6e34ae526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#discussion_r1822707274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,527 @@
> [...]
> +
> +      States = lib.mkOption {
> +        default = [ ];
> +        description = ''
> +          List of per-platform low power states.
> +        '';
> +
> +        type = with lib.types; listOf (submodule statesSubmodule);

```suggestion
      States = lib.mkOption {
        type = with lib.types; listOf (submodule statesSubmodule);
        default = [ ];
        description = "List of per-platform low power states.";
```
Can you put all the type arguments in the beginning of mkOption and not with an extra new line in the end? It could be easily missed there and is generally not how we write things.
