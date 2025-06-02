From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Mon, 02 Jun 2025 06:36:04 +0000
Message-ID: <412971.rc2120191025@nixpkgs.nixlore.dev>
In-Reply-To: <412971.rc2120188269@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev> <412971.rc2120188269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#discussion_r2120191025
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -304,21 +327,28 @@ rec {
> [...]
> +  inherit pycharm pycharm-bin; # TODO: Add pycharm-src once Jetbrains provides way to build PyCharm from source.
>  
> -  pycharm-community-src = buildPycharm {
> -    pname = "pycharm-community";
> -    fromSource = true;
> -  };
> +  # TODO: Replace with alias (see bottom) once pycharm-src is available.
> +  pycharm-community-bin =

Oh, I see the commented out block below. Don't think there is a way to have a soft warning, unfortunately.
