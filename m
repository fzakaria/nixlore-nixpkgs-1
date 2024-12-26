From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Thu, 26 Dec 2024 10:32:01 +0000
Message-ID: <361257.rc1897832513@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.382850477a22@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.382850477a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1897832513
X-GitHub-Login: gepbird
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

Same
