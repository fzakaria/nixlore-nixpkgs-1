From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 23:01:41 +0000
Message-ID: <319137.rc1635568310@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635568310
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch b/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch
> @@ -1,45 +1,20 @@
> [...]
>  -    set(eigen_INCLUDE_DIRS  "${eigen_SOURCE_DIR}")
>  +    FetchContent_MakeAvailable(eigen)
>  +    add_library(eigen ALIAS Eigen3::Eigen)
> -+
>  +    # Onnxruntime doesn't always use `eigen` as a target in
>  +    # `target_link_libraries`, sometimes it just uses
>  +    # `target_include_directories`:
>  +    get_target_property(eigen_INCLUDE_DIRS Eigen3::Eigen INTERFACE_INCLUDE_DIRECTORIES)

I really need to upstream a `-DPREFER_SYSTEM_LIBS` type of switch..... tired of having to carry around patches which disable network behaviors.
