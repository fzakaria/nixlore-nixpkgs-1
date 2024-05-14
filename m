From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: fix tests, remove minimal profile
Date: Tue, 14 May 2024 17:19:10 +0000
Message-ID: <311689.rc1600397052@nixpkgs.nixlore.dev>
In-Reply-To: <311689.patch.5eb28724fe3a@nixpkgs.nixlore.dev>
References: <311689@nixpkgs.nixlore.dev> <311689.patch.5eb28724fe3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311689#discussion_r1600397052
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -265,6 +266,7 @@ in stdenv.mkDerivation {
>  
>    passthru = {
>      inherit extensionPack; # for inclusion in profile to prevent gc
> +    tests.virtualbox = nixosTests.virtualbox;

This doesn't actually run the tests when running `nix-build -A virtualbox.passthru.tests` because `nixosTests.virtualbox` is an attrset.
