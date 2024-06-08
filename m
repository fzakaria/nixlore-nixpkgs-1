From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: fix audio state loading on system start
Date: Sat, 08 Jun 2024 22:29:10 +0000
Message-ID: <316108.rc1632123170@nixpkgs.nixlore.dev>
In-Reply-To: <316108.patch.4b0fd3799011@nixpkgs.nixlore.dev>
References: <316108@nixpkgs.nixlore.dev> <316108.patch.4b0fd3799011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316108#discussion_r1632123170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -106,7 +106,8 @@ in
>          serviceConfig = {
>            Type = "oneshot";
>            RemainAfterExit = true;
> -          ExecStart = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";
> +          ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";

That should use tmpfiles instead
