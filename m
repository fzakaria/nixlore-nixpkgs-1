From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cinnamon: Do not set QT_QPA_PLATFORMTHEME
Date: Thu, 12 Dec 2024 09:07:51 +0000
Message-ID: <364267.rc1881666476@nixpkgs.nixlore.dev>
In-Reply-To: <364267.patch.7e685d369325@nixpkgs.nixlore.dev>
References: <364267@nixpkgs.nixlore.dev> <364267.patch.7e685d369325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364267#discussion_r1881666476
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -220,13 +220,6 @@ in
>        programs.bash.vteIntegration = mkDefault true;
>        programs.zsh.vteIntegration = mkDefault true;
>  
> -      # Qt application style
> -      qt = {
> -        enable = mkDefault true;

Not sure if `qt.enable = true` is still required or not, as we add Qt 6 wayland plugin in this way. Maybe it's also propagated by other options?
