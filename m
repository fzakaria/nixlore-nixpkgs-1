From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 09:50:23 +0000
Message-ID: <398587.rc2347226750@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347226750
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ./service.nix
> +    ./settings.nix
> +    ./zone.nix
> +  ];
> +
> +  options.services.firewalld = {
> +    enable = lib.mkEnableOption "FirewallD";
> +    package = lib.mkPackageOption pkgs "firewalld" { };

Tip: `mkPackageOption` allows setting "name" and "default" separately (if unset, the "default" matches the "name").

"name" shows up in the option description, while "default" is used to select the default package and create the defaultText for the docs.

If you wanted, you could use this to make it match your enable option:

```suggestion
    package = lib.mkPackageOption pkgs "FirewallD" {
      default = "firewalld";
    };
```
