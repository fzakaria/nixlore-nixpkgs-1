From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Thu, 02 Jan 2025 10:20:13 +0000
Message-ID: <367229.rc1900727350@nixpkgs.nixlore.dev>
In-Reply-To: <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1900727350
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -173,63 +191,69 @@ let
> [...]
> -        sed -i 's|/bin/ls|${coreutils}/bin/ls|' src/fish_tests.cpp
> -        sed -i 's|is_potential_path(L"/usr"|is_potential_path(L"/nix"|' src/fish_tests.cpp
> -        sed -i 's|L"/bin/echo"|L"${coreutils}/bin/echo"|' src/fish_tests.cpp
> -        sed -i 's|L"/bin/c"|L"${coreutils}/bin/c"|' src/fish_tests.cpp
> -        sed -i 's|L"/bin/ca"|L"${coreutils}/bin/ca"|' src/fish_tests.cpp
> -        # disable flakey test
> -        sed -i '/{TEST_GROUP("history_races"), history_tests_t::test_history_races},/d' src/fish_tests.cpp
> +        sed -i 's|"/bin/ls"|"${lib.getExe' coreutils "ls"}"|' src/builtins/tests/test_tests.rs

Could we use `substituteInPlace --fail` for all these simple `sed -i`? So we can assert their presences and avoid escaping trap.
