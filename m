From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 27 Jan 2025 00:18:25 +0000
Message-ID: <371316.rc1929901210@nixpkgs.nixlore.dev>
In-Reply-To: <371316.patch.dbd31d478b76@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev> <371316.patch.dbd31d478b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#discussion_r1929901210
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -64,10 +60,9 @@ let
>            "man"
>          ];
>  
> -        nativeBuildInputs = lib.optionals needsAutogen [
> +        nativeBuildInputs = [
>            autoconf
>            libtool
> -          python3

I'm seeing a subversion configure error for all platforms about missing python in PATH for autogen.sh
