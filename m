From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 13 Aug 2024 15:16:24 +0000
Message-ID: <334269.rc1715482972@nixpkgs.nixlore.dev>
In-Reply-To: <334269.rc1714841319@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.rc1714841319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1715482972
X-GitHub-Login: lf-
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

separateDebugInfo does that. I'm not sure if our Mac builds are relatedly haunted because that attr is broken on the platform.
