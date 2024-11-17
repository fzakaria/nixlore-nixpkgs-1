From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: fix calyx build
Date: Sun, 17 Nov 2024 23:51:17 +0000
Message-ID: <348299.rc1845699564@nixpkgs.nixlore.dev>
In-Reply-To: <348299.rc1804058868@nixpkgs.nixlore.dev>
References: <348299@nixpkgs.nixlore.dev> <348299.rc1804058868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348299#discussion_r1845699564
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -25,12 +27,11 @@
>  let
>    version = "0.24.8";
>  
> -  src = fetchFromGitLab {

You're right, I must have misread the fetchers section of the reference manual and thought that leaveDotGit required using fetchgit. What the docs actually say is that if leaveDotGit is true then the platform-specific fetcher will revert to using fetchgit automatically but that doesn't require any other change. Thanks for catching that, I'm pushing a new version switching back to fetchFromGitLab.
