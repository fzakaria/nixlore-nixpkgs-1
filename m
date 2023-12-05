From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Tue, 05 Dec 2023 03:36:14 +0000
Message-ID: <272092.rc1414832115@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1414468384@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1414468384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1414832115
X-GitHub-Login: UARTman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +  src = source;
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];

Because `gtkclipblock` submodules and builds `funchook-helper`, which submodules and builds `funchook`, which is a CMake project.
