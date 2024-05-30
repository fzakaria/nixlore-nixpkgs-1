From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.nix-misc: split from nixosTests.misc
Date: Thu, 30 May 2024 16:16:57 +0000
Message-ID: <315927.rc1621039159@nixpkgs.nixlore.dev>
In-Reply-To: <315927.patch.e124b02edd3f@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev> <315927.patch.e124b02edd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927#discussion_r1621039159
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix/misc.nix b/nixos/tests/nix/misc.nix
> @@ -0,0 +1,64 @@
> [...]
> +    passthru.override = args': testsForPackage (args // args');
> +  };
> +
> +  testMiscFeatures = { nixPackage, ... }: pkgs.testers.nixosTest (
> +  let
> +    foo = pkgs.writeText "foo" "Hello World";
> +  in {
> +    name = "${nixPackage.pname}-misc";

Uses pname now
