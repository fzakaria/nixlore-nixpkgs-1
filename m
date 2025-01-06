From: "someone-stole-my-name" <someone-stole-my-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amuled: add systemd hardening options
Date: Mon, 06 Jan 2025 15:51:51 +0000
Message-ID: <354517.rc1904322033@nixpkgs.nixlore.dev>
In-Reply-To: <354517.rc1904276466@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev> <354517.rc1904276466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517#discussion_r1904322033
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -61,20 +63,46 @@ in
> [...]
> -      script = ''
> -        ${pkgs.su}/bin/su -s ${pkgs.runtimeShell} ${user} \
> -            -c 'HOME="${cfg.dataDir}" ${pkgs.amule-daemon}/bin/amuled'
> -      '';
> +      environment.HOME = cfg.dataDir;
> +
> +      serviceConfig = {
> +        Type = "forking";

Just tested, and it works fine without it, changed in https://github.com/NixOS/nixpkgs/pull/354517/commits/b0555317b402af77149a248ed40a0636fc5ee464, thanks.
