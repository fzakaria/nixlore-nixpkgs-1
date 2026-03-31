From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix sudo wheel group requirement
Date: Tue, 31 Mar 2026 12:22:37 +0000
Message-ID: <406038.rc3015542320@nixpkgs.nixlore.dev>
In-Reply-To: <406038.rc3010568971@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev> <406038.rc3010568971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038#discussion_r3015542320
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -321,6 +327,7 @@ in
>        createHome = true;
>        shell = "${pkgs.bash}/bin/bash";
>        group = "btrbk";
> +      extraGroups = sudoWheel;

Even with the pre-configuration of `btrbk ALL=(ALL:ALL) !ALL`, due to the `wheel` group, it may still leak elsewhere?
