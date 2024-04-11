From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.4.1 -> 1.5.2
Date: Thu, 11 Apr 2024 16:39:11 +0000
Message-ID: <303308.rc1561313683@nixpkgs.nixlore.dev>
In-Reply-To: <303308.rc1560911750@nixpkgs.nixlore.dev>
References: <303308@nixpkgs.nixlore.dev> <303308.rc1560911750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303308#discussion_r1561313683
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -21,65 +19,68 @@ let
> [...]
> +    substituteInPlace 3rdParty/SDL_audiolib/CMakeLists.txt --replace-fail "${SDL_audiolib.url}" "${SDL_audiolib}"
> +    substituteInPlace 3rdParty/simpleini/CMakeLists.txt --replace-fail "${simpleini.url}" "${simpleini}"
>    '';
>  
>    cmakeFlags = [
> -    "-DBINARY_RELEASE=ON"
> -    "-DVERSION_NUM=${version}"
> +    "-DCMAKE_BUILD_TYPE=Release"

you're right, fixed.
