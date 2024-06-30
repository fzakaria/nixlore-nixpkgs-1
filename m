From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 08:14:08 +0000
Message-ID: <272380.rc1660098701@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660098701
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -159,27 +154,20 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -ie "s#mavenCentral()#mavenCentral(); maven { url '${deps}' }#g" Arc/build.gradle
> -    sed -ie "s#wget.*freetype.* -O #cp ${freetypeSource} #" Arc/extensions/freetype/build.gradle
> -    sed -ie "/curl.*glew/{;s#curl -o #cp ${glewSource} #;s# -L http.*\.zip##;}" Arc/backends/backend-sdl/build.gradle
> -    sed -ie "/curl.*sdlmingw/{;s#curl -o #cp ${SDLmingwSource} #;s# -L http.*\.tar.gz##;}" Arc/backends/backend-sdl/build.gradle
> +  gradleFlags = [ "-Pbuildversion=${buildVersion}" ];
>  
> -    pushd Mindustry
> +  buildPhase = with lib; optionalString enableServer ''

note that `dist:desktop` and `dist:server` got reordered because it fails to build otherwise due to `duplicatesStrategy` not being set for `dist:server` (it still built fine if you build only client/only server)
