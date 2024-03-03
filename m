From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 12:41:22 +0000
Message-ID: <291913.rc1510256943@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1510229607@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1510229607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510256943
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -652,15 +653,6 @@ in
> [...]
> -      let dmConf = cfg.displayManager;
> -          noDmUsed = !(dmConf.gdm.enable
> -                    || dmConf.sddm.enable
> -                    || dmConf.xpra.enable
> -                    || dmConf.lightdm.enable);
> -      in mkIf (noDmUsed) (mkDefault false);
> -
>      hardware.opengl.enable = mkDefault true;

What is the point of this PR if making use of its purported functionality results in a broken system?
