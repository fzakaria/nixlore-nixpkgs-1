From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix sudo wheel group requirement
Date: Mon, 30 Mar 2026 15:45:36 +0000
Message-ID: <406038.rc3010656839@nixpkgs.nixlore.dev>
In-Reply-To: <406038.rc3010568971@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev> <406038.rc3010568971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038#discussion_r3010656839
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -321,6 +327,7 @@ in
>        createHome = true;
>        shell = "${pkgs.bash}/bin/bash";
>        group = "btrbk";
> +      extraGroups = sudoWheel;

wheel gives sudo the setuid, this is necessary to even invoke sudo at all, the rules themselves are for NOPASSWD, however I will have to test and see if this leave the user with permissions it shouldn't have, thanks for the concern
