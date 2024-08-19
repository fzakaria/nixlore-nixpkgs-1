From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.systemd-boot.memtest86: only run when `memtest86plus` is available
Date: Mon, 19 Aug 2024 14:23:42 +0000
Message-ID: <335825.rc1721878610@nixpkgs.nixlore.dev>
In-Reply-To: <335825.patch.9f58d1ea95aa@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev> <335825.patch.9f58d1ea95aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825#discussion_r1721878610
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -269,7 +269,7 @@ in
>      '';
>    };
>  
> -  memtest86 = makeTest {
> +  memtest86 = pkgs.lib.mkIf (system == "x86_64-linux") (makeTest {

Maybe use `availableOn`?
