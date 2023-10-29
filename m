From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 29 Oct 2023 10:11:18 +0000
Message-ID: <262579.rc1375407428@nixpkgs.nixlore.dev>
In-Reply-To: <262579.patch.0dd2112aa6fa@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.patch.0dd2112aa6fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1375407428
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34933,7 +34933,9 @@ with pkgs;
>      inherit (darwin) sigtool;
>    };
>  
> -  qemu-utils = callPackage ../applications/virtualization/qemu/utils.nix { };
> +  qemu-utils = qemu.override (o: {

`override` can take an attrset — no need for a function.
