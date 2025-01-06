From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amuled: add systemd hardening options
Date: Mon, 06 Jan 2025 15:14:35 +0000
Message-ID: <354517.rc1904276466@nixpkgs.nixlore.dev>
In-Reply-To: <354517.patch.b0555317b402@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev> <354517.patch.b0555317b402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517#discussion_r1904276466
X-GitHub-Login: xanderio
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

Is there a reason where using a `forking` service here, instead of dropping the `--full-deamon` arg below and letting systemd handle the rest?
