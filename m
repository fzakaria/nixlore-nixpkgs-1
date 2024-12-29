From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Sun, 29 Dec 2024 22:46:28 +0000
Message-ID: <361257.rc1899203871@nixpkgs.nixlore.dev>
In-Reply-To: <361257.rc1897823553@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.rc1897823553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899203871
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -84,12 +79,12 @@ in
>          createHome = true;
>          home = "/var/lib/shairport-sync";
>          group = cfg.group;
> -        extraGroups = [ "audio" ] ++ optional (config.hardware.pulseaudio.enable || config.services.pipewire.pulse.enable) "pulse";
> +        extraGroups = [ "audio" ] ++ lib.optional config.hardware.pulseaudio.enable "pulse";

resolved
