From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyi: init at 1.0.4
Date: Tue, 05 Nov 2024 15:56:28 +0000
Message-ID: <332964.rc1829607513@nixpkgs.nixlore.dev>
In-Reply-To: <332964.rc1826592398@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev> <332964.rc1826592398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964#discussion_r1829607513
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "dnkl";
> +    repo = "fyi";
> +    rev = finalAttrs.version;
> +    hash = "sha256-UGkShHziREQTkQUlbFXT1144BiBApFVbCvu5A1DuoMI=";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];

Yes. Otherwise:
```
Did not find pkg-config by name 'pkg-config'
Found pkg-config: NO
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency scdoc found: NO

meson.build:19:8: ERROR: Dependency lookup for scdoc with method 'pkgconfig' failed: Pkg-config for machine build machine not found. Giving up.
```
