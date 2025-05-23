From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Fri, 23 May 2025 07:53:32 +0000
Message-ID: <377614.rc2104031301@nixpkgs.nixlore.dev>
In-Reply-To: <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2104031301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -75,33 +97,14 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> -    in
> -    ''
> -      sed -i src/ver/CMakeLists.txt -e "s-set(VERSION \".*\")-set(VERSION \"$version\")-"
> -      rm -rf data/strings
> -      cp -r ${strings} data/strings
> -    '';
> +  postPatch = ''
> +    sed -i src/ver/CMakeLists.txt -e "s-set(VERSION \".*\")-set(VERSION \"$version\")-"

Can we use `substituteInPlace` for this?
