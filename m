From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nioxs/systemd-repart: fix tests
Date: Fri, 01 Mar 2024 05:24:03 +0000
Message-ID: <291226.rc1508497200@nixpkgs.nixlore.dev>
In-Reply-To: <291226.patch.bbe38f83c004@nixpkgs.nixlore.dev>
References: <291226@nixpkgs.nixlore.dev> <291226.patch.bbe38f83c004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291226#discussion_r1508497200
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -76,6 +76,8 @@ let
>  
>    upstreamWants = [
>      "sysinit.target.wants"
> +    "initrd-root-fs.target.wants"

Would be nice to include "initrd-root-device.target.wants" as well, not that it addresses the repart test
