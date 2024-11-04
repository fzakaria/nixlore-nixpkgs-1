From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Mon, 04 Nov 2024 01:34:07 +0000
Message-ID: <351010.rc1827118147@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1825266242@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1825266242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1827118147
X-GitHub-Login: greg-hellings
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

> It must've broke within 30 days

[This is the commit](https://github.com/NixOS/nixpkgs/commit/bc0395ee6f9964065665adf3d365a2f93c3b4ca5) where my bisect of the staging branch shows the breakage appearing.
