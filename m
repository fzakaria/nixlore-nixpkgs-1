From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.nix-misc: split from nixosTests.misc
Date: Sun, 09 Jun 2024 16:26:19 +0000
Message-ID: <315927.rc1632347583@nixpkgs.nixlore.dev>
In-Reply-To: <315927.rc1621036195@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev> <315927.rc1621036195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927#discussion_r1632347583
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -260,7 +260,7 @@ let
>      passthru = {
>        inherit aws-sdk-cpp boehmgc;
>        tests = {
> -        misc = nixosTests.misc.lix.passthru.override { nixPackage = self; };
> +        misc = nixosTests.nix-misc.lix.passthru.override { nixPackage = self; };

This is because `discoverTests` will shortcut as soon as it sees the `test` attribute.
