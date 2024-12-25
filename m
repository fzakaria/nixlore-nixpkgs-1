From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Wed, 25 Dec 2024 00:30:14 +0000
Message-ID: <367781.rc1897012307@nixpkgs.nixlore.dev>
In-Reply-To: <367781.patch.daaab4b15344@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev> <367781.patch.daaab4b15344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#discussion_r1897012307
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
> @@ -0,0 +1,37 @@
> [...]
> +      after = [ "graphical-session.target" ];
> +      environment = {
> +        XDG_DATA_DIRS = "/run/current-system/sw/share";
> +      };
> +
> +      serviceConfig = {
> +        User = "root";
> +        Group = "root";

Any chance this can be run as a non-root user with capabilities?
