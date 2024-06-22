From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Sat, 22 Jun 2024 04:10:19 +0000
Message-ID: <318620.rc1649554160@nixpkgs.nixlore.dev>
In-Reply-To: <318620.rc1649270210@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.rc1649270210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649554160
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,32 +1,17 @@
> [...]
> -, gcc, python3Packages, perl, perlPackages, makeWrapper, fetchpatch
> -}:
> +, gcc, python3Packages, perl, perlPackages, makeWrapper, }:
>  
>  stdenv.mkDerivation rec {
>    pname = "john";
> -  version = "1.9.0-jumbo-1";
> +  version = "rolling-2404";

Generic update scripts/bots are gonna have a hard time dealing with that. Wish there was a update script. 

If you'd like to design an update script for it, you can fetch the tag from `john-packages` repo, and somehow get the commit hash from `Created-on_2024-04-03.txt` release file. Then substitute the commit hash in the package definition. 

I'd assume that would be a lot complex to design, I am not opposed to the idea of fetching the latest commit/making it stay on bleeding edge all the time. There is `unstableGitUpdater` for that too, so bots like r-ryantm can easily update it even in a maintainer crisis.
