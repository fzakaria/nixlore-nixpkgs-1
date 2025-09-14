From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 13:15:11 +0000
Message-ID: <398587.rc2347322761@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347226750@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347226750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347322761
X-GitHub-Login: Prince213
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

My thoughts are that `mkPackageOption` is providing a default package name so it should be in lower case.  But for `mkEnableOption` we need the project name, which should be `FirewallD`.
