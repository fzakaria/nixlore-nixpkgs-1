From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Thu, 31 Oct 2024 23:04:02 +0000
Message-ID: <351010.rc1825266242@nixpkgs.nixlore.dev>
In-Reply-To: <351010.patch.708a493c1397@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.patch.708a493c1397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1825266242
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,28 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>        url = "https://src.fedoraproject.org/rpms/mingw-python3.git";
> -      rev = "45c45833ab9e5480ad0ae00778a05ebf35812ed4"; # for python 3.11.5 at the time of writing.
> -      sha256 = "sha256-KIyNvO6MlYTrmSy9V/DbzXm5OsIuyT/BEpuo7Umm9DI=";
> +      rev = "3edecdbfb4bbf1276d09cd5e80e9fb3dd88c9511"; # for python 3.11.9 at the time of writing.
> +      hash = "sha256-kpXoIHlz53+0FAm/fK99ZBdNUg0u13erOr1XP2FSkQY=";
>      };
> -  in [
> -    "${mingw-patch}/*.patch"

It worked when I merged https://github.com/NixOS/nixpkgs/pull/227818 and the last time I tried to compile python3 mingw (with patch conflicts) about a month ago.
Did the nix update from 2.18 to 2.24 break it? or did one of the recent structuredAttrs PRs break it?
