From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix sudo wheel group requirement
Date: Tue, 31 Mar 2026 13:13:25 +0000
Message-ID: <406038.rc3015830849@nixpkgs.nixlore.dev>
In-Reply-To: <406038.rc3010568971@nixpkgs.nixlore.dev>
References: <406038@nixpkgs.nixlore.dev> <406038.rc3010568971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406038#discussion_r3015830849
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

I would say that this does open security hole specifically, however, if the PR were to close, there would still be a way to tell users who come to face this problem to try other backends.
