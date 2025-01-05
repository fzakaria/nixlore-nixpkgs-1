From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amuled: add systemd hardening options
Date: Sun, 05 Jan 2025 11:17:17 +0000
Message-ID: <354517.rc1903248669@nixpkgs.nixlore.dev>
In-Reply-To: <354517.patch.b0555317b402@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev> <354517.patch.b0555317b402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517#discussion_r1903248669
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -66,15 +68,37 @@ in
> [...]
> -      '';
> -
> -      script = ''
> -        ${pkgs.su}/bin/su -s ${pkgs.runtimeShell} ${user} \
> -            -c 'HOME="${cfg.dataDir}" ${pkgs.amule-daemon}/bin/amuled'
> -      '';
> +      serviceConfig = {
> +        Environment = [ "HOME=${cfg.dataDir}" ];

Maybe use `systemd.services.amuled.environment.HOME` instead?
