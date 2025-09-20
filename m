From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 06:41:43 +0000
Message-ID: <398587.rc2365356744@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2348889451@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2348889451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365356744
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  options.services.firewalld = {
> +    enable = lib.mkEnableOption "FirewallD";
> +    package = lib.mkPackageOption pkgs "firewalld" { };
> +    packages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      description = "Packages providing firewalld zones and other files.";
> +    };

I took inspirations from [`systemd.packages`](https://search.nixos.org/options?channel=unstable&show=systemd.packages) just to be consistent.  We can change this if there is a better description.

Also if one want to add custom files to firewalld then it's not bad to read how the module is implemented, so this shouldn't be a issue.

I've also added description about what files will be linked and seen by firewalld.
