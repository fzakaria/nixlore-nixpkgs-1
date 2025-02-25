From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Tue, 25 Feb 2025 05:03:52 +0000
Message-ID: <383163.rc1968914176@nixpkgs.nixlore.dev>
In-Reply-To: <383163.patch.00e7e2644c91@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev> <383163.patch.00e7e2644c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#discussion_r1968914176
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -60,8 +60,8 @@ let
>          ] ++ (overrides.buildInputs or [ ]);
>  
>          cmakeFlags = [
> -          "-D g15=OFF"
> -          "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
> +          (lib.cmakeBool "g15" false)
> +          (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17") # protobuf >22 requires C++ 17

I don't see an advantage of using these "helpers" here. They only hide what's done. Please remove this patch.
