From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Wed, 27 Dec 2023 22:38:41 +0000
Message-ID: <274919.rc1437279234@nixpkgs.nixlore.dev>
In-Reply-To: <274919.rc1433628424@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.rc1433628424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1437279234
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -56,6 +56,15 @@ stdenv.mkDerivation rec {
>      libXrandr
>    ];
>  
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath ([

Good question. I tested, and removing `runtimeDependencies` still breaks the package.

My reason for adding these lines is mostly that I was noticing issues on my laptop (running wayland) that seemed related to these libraries being missing (mostly my cursor randomly not working), and adding these options seemed to fix it. As far as I can tell, there are no negative consequences to including these in the rpath (and these lines are generally included with JUCE apps), so I would like to include them to see if they solve these issues with the package. If nothing changes, I will just remove them in the future. From my testing though, it seems that they do solve the problem.
