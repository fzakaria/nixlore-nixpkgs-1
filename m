From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sat, 13 Apr 2024 10:58:37 +0000
Message-ID: <302688.rc1563951656@nixpkgs.nixlore.dev>
In-Reply-To: <302688.rc1563941125@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.rc1563941125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563951656
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -168,8 +168,11 @@ stdenv.mkDerivation {
>      "sysconfdir=\${out}/etc/ssh"
>    ];
>  
> -  passthru.tests = {
> -    borgbackup-integration = nixosTests.borgbackup;
> +  passthru = {

A NixOS test? We are not in a worse place than what we currently have on `master` and I am probably not the best person to write this test and to maintain it

https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563165964
