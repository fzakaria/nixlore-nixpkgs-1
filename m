From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Wed, 06 Dec 2023 09:55:35 +0000
Message-ID: <272092.rc1417026640@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1414468384@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1414468384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1417026640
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

Is there any way to make it less confusing/pass CMake to meson in a way that won't modify the build/install phases? Or at least get the commands that run each build/install to see what happens?

I am also a bit confused as to how that ambiguity affects us practically speaking, because I definitely know the package builds/installs correctly (using meson) and the artifact produced works as advertised...
