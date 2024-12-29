From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Sun, 29 Dec 2024 22:46:52 +0000
Message-ID: <361257.rc1899203909@nixpkgs.nixlore.dev>
In-Reply-To: <361257.rc1897832513@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.rc1897832513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899203909
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -152,60 +149,45 @@ in {
> [...]
>        wants = ["tailscaled.service"];
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
>          Type = "oneshot";
>        };
>        script = ''
> -        ${lib.getExe cfg.package} set ${escapeShellArgs cfg.extraSetFlags}
> +        ${cfg.package}/bin/tailscale set ${lib.escapeShellArgs cfg.extraSetFlags}

resolved
