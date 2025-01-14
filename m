From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Tue, 14 Jan 2025 19:10:37 +0000
Message-ID: <366190.rc1915465455@nixpkgs.nixlore.dev>
In-Reply-To: <366190.patch.5abb11bbe70c@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.patch.5abb11bbe70c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1915465455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -68,36 +69,38 @@ in
> [...]
> -        ExecStart = "${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf";
> -        ExecReload = "${pkgs.bird}/bin/birdc configure";
> -        ExecStop = "${pkgs.bird}/bin/birdc down";
> +        User = "bird";
> +        Group = "bird";
> +        ExecStart = "${cfg.package}/bin/bird -c /etc/bird/bird.conf";
> +        ExecReload = "${cfg.package}/bin/birdc configure";
> +        ExecStop = "${cfg.package}/bin/birdc down";

Lets use lib.getExe' here
