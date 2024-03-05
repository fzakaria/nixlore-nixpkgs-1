From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Tue, 05 Mar 2024 02:25:29 +0000
Message-ID: <292459.rc1512049618@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1510426800@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1510426800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1512049618
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
> @@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DYAML_CPP_BUILD_TOOLS=false"
> -    "-DYAML_BUILD_SHARED_LIBS=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
> +    "-DYAML_BUILD_SHARED_LIBS=${lib.boolToString (!static)}"

Yeah, all those flags should use `(lib.cmakeBool )` IMO; but the others are literal strings so it's fine to leave that work for someone else
