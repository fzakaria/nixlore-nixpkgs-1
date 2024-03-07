From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add package tests
Date: Thu, 07 Mar 2024 09:40:57 +0000
Message-ID: <277530.rc1515848541@nixpkgs.nixlore.dev>
In-Reply-To: <277530.rc1513513870@nixpkgs.nixlore.dev>
References: <277530@nixpkgs.nixlore.dev> <277530.rc1513513870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277530#discussion_r1515848541
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -99,6 +108,22 @@ rec {
>          echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
>        '';
>  
> +      passthru.tests = {

Turns out Gradle wants to extract the library to `$HOME/native`, which is not writable on macOS, apparently. Will try to figure out how to work around that.
