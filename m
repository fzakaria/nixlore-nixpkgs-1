From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Wed, 13 Mar 2024 13:03:12 +0000
Message-ID: <292338.rc1523221669@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1523221669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    libGL
> +    libxkbcommon
> +    libX11
> +    libXcursor
> +    libXi
> +    libXrandr
> +    wayland
> +  ];

The order of the lists is significant, in the sense `[ X Y ]` generates a code different from `[ Y X ]` (regardless they both work fine at the end).
So, keep the lists in ASCII-betical order:

```suggestion
  nativeBuildInputs = [ 
    cmake 
    makeWrapper
    pkg-config 
  ];
  
  buildInputs = [
    fontconfig
    libGL
    libX11
    libXcursor
    libXi
    libXrandr
    libxkbcommon
    wayland
  ];
```

P.S.: doesn't it require X-Wayland?
