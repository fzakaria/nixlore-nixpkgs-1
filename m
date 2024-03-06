From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Wed, 06 Mar 2024 21:38:44 +0000
Message-ID: <292459.rc1515189810@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1510426800@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1510426800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1515189810
X-GitHub-Login: SomeoneSerge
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

They'd get updated eventually. One would often abstain from rewriting things just for the sake of formatting so as not to inflate the diff. In this case there is only a total of 3 flags -> no excess review burden -> it's entirely your call:)
