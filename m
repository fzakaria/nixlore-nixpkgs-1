From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 23:38:59 +0000
Message-ID: <262650.rc1376904823@nixpkgs.nixlore.dev>
In-Reply-To: <262650.rc1376264041@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.rc1376264041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376904823
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -37,13 +32,15 @@ let
>  
>    javafxModules = [ "base" "controls" "media" "swing" "web" "fxml" "graphics" ];
>  
> +  appClasspath = "share/${pname}";

Any time a path is used more than once in a package, I think it should be a variable. The name of the variable documents the purpose of the path and gives editors an unambiguous way to find all the places this directory is referenced. This variable is used once when constructing the `classpath` variable, and once when copying the JARs to $out.
