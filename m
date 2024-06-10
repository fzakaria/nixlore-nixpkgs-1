From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Mon, 10 Jun 2024 14:22:39 +0000
Message-ID: <318175.rc1633342071@nixpkgs.nixlore.dev>
In-Reply-To: <318175.rc1633272376@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev> <318175.rc1633272376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#discussion_r1633342071
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    supportExperimental.enable = lib.mkEnableOption "Experimental features support";
> +
> +    support32Bit.enable = lib.mkEnableOption "32-bit driver support";
> +    support32Bit.package = lib.mkPackageOption pkgs.driversi686Linux "amdvlk" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrs;

```suggestion
      type = with lib.types; attrsOf (either str int);
```

Yes! Please add a note in the 24.11 release notes :)
