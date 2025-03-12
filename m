From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 12 Mar 2025 21:41:23 +0000
Message-ID: <384691.rc1992334916@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990310064@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990310064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1992334916
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -66,6 +66,7 @@ let
>          cmakeFlags = [
>            "-D g15=OFF"
>            "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
> +          "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds

I am no C++ expert, but to my understanding this combines several c++ source or header files into bigger compilation units to speed up compilation. I mainly wanted it to make sure that we compile the code as similar to upstream as possible. [Also see the CMAKE Documentation on that feature](https://cmake.org/cmake/help/v3.31/variable/CMAKE_UNITY_BUILD.html)

Does that resolve this issue for you?
