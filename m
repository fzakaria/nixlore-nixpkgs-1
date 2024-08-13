From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 13 Aug 2024 07:53:57 +0000
Message-ID: <334269.rc1714841319@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1714841319
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -184,10 +191,15 @@ stdenv.mkDerivation {
>        ''}
>      '';
>  
> -  mesonBuildType = "release";
> +  # -O3 seems to anger a gcc bug and provide no performance benefit.
> +  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114360
> +  # We use -O2 upstream https://gerrit.lix.systems/c/lix/+/554
> +  mesonBuildType = "debugoptimized";

hmm, i think we explicitly want to separate the debug stuff in a different output, i don't think debugoptimized does that?
