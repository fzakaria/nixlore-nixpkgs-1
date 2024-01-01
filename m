From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 20:24:00 +0000
Message-ID: <278126.rc1439080543@nixpkgs.nixlore.dev>
In-Reply-To: <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev> <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#discussion_r1439080543
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +      --replace 'FetchContent_Declare(boostpfr      URL https://github.com/boostorg/pfr/archive/refs/tags/2.0.3.tar.gz)' "find_package(Boost COMPONENTS headers)"
> +
> +    substituteInPlace server/CMakeLists.txt \
> +      --replace 'Boost::pfr' 'Boost::headers'
> +
> +    substituteInPlace common/CMakeLists.txt \
> +      --replace 'FetchContent_MakeAvailable(boostpfr)' "find_package(Boost COMPONENTS headers)" \
> +      --replace 'target_link_libraries(wivrn-common PUBLIC Boost::pfr)' 'target_link_libraries(wivrn-common PUBLIC Boost::headers)'

Please add comments explaining the context, e.g. link the preceding discussion:
- https://github.com/Meumeu/WiVRn/issues/27
- https://github.com/boostorg/pfr/issues/66
