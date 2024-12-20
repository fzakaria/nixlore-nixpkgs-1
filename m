From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Fri, 20 Dec 2024 22:47:02 +0000
Message-ID: <362825.rc1894477913@nixpkgs.nixlore.dev>
In-Reply-To: <362825.rc1894453193@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.rc1894453193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1894477913
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -80,68 +90,90 @@ in
> [...]
> +
> +          (lib.mkIf (!cfg.useUpstreamPasswordAgent) [
> +            "${pkgs.gnugrep}/bin/grep"
> +            "${config.boot.initrd.systemd.package}/lib/systemd/systemd-reply-password"
> +            (lib.getExe' cfg.package "unl0kr")
> +          ])
> +
> +          (lib.mkIf (cfg.useUpstreamPasswordAgent) [ cfg.package ])

I do not understand
