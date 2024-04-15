From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Mon, 15 Apr 2024 03:54:00 +0000
Message-ID: <303969.rc1565152517@nixpkgs.nixlore.dev>
In-Reply-To: <303969.rc1564942475@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.rc1564942475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1565152517
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {

I'd recommend fetchFromGitHub as it should be fetched from GitHub releases.
Anyways, please squash the commits into one.
By `git rebase --interactive HEAD~3`, set the newer two commits from `pick` to `squash`. Then force push the changes using `git push --force-with-lease`.
