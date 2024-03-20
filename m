From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Wed, 20 Mar 2024 10:59:53 +0000
Message-ID: <295600.rc1531884021@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1531884021
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

@MrFreezeex I had another look, and I'm fairly certain it's an upstream bug in the C++ of the `bridge-gui-tester` component of the GUI, a development tool that can be safely excluded from the build. I just removed `add_subdirectory(bridge-gui-tester)` from the main `CMakeLists.txt`, and it results in a smaller, faster build too! See https://github.com/NixOS/nixpkgs/blob/df4ffc959dda485ed0f81d2fdd1c8525f6034b19/pkgs/by-name/pr/protonmail-bridge-gui/package.nix#L62
