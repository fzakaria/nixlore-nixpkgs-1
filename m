From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.systemd-boot.memtest86: only run when `memtest86plus` is available
Date: Mon, 19 Aug 2024 14:30:27 +0000
Message-ID: <335825.rc1721889479@nixpkgs.nixlore.dev>
In-Reply-To: <335825.rc1721878610@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev> <335825.rc1721878610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825#discussion_r1721889479
X-GitHub-Login: nicoonoclaste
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

Like [so](https://github.com/NixOS/nixpkgs/pull/335825/commits/eb2df535845538261a9ad87058b1dd53bc27ec2e) ?

PS: thanks, TIL about `lib.meta.availableOn` :green_heart:
