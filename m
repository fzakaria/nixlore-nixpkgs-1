From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 04 Mar 2025 14:22:31 +0000
Message-ID: <384691.rc1979564852@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1979368069@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1979368069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1979564852
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -61,8 +61,8 @@ let
>          ] ++ (overrides.buildInputs or [ ]);
>  
>          cmakeFlags = [
> -          "-D g15=OFF"
> -          "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
> +          (lib.cmakeBool "g15" false)

Also, please revert similar changes in other commits.
