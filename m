From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: fix tests, remove minimal profile
Date: Tue, 14 May 2024 22:04:53 +0000
Message-ID: <311689.rc1600707227@nixpkgs.nixlore.dev>
In-Reply-To: <311689.rc1600397052@nixpkgs.nixlore.dev>
References: <311689@nixpkgs.nixlore.dev> <311689.rc1600397052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311689#discussion_r1600707227
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -265,6 +266,7 @@ in stdenv.mkDerivation {
>  
>    passthru = {
>      inherit extensionPack; # for inclusion in profile to prevent gc
> +    tests.virtualbox = nixosTests.virtualbox;

Good catch. I believe I fixed this in https://github.com/NixOS/nixpkgs/commit/5eb28724fe3a05a6bb9b9f5cbd44c5d73526c6a9.
