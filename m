From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 14:22:55 +0000
Message-ID: <328247.rc1695331279@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1695331279
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -1,106 +1,56 @@
> [...]
> -          return [ "${addDriverRunpath.driverLink}/lib" ]
> -      EOF
> -    ''
> -    + lib.optionalString cudaSupport ''
> -      # Use our linker flags
> -      substituteInPlace python/triton/common/build.py \
> -        --replace '${subs.ldFlags.oldStr}' '${subs.ldFlags.newStr}'
> +        --replace-fail "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\

I'm not sure what changed?
