From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-bin: 135.0-1 -> 136.0-2
Date: Thu, 06 Mar 2025 21:10:19 +0000
Message-ID: <387662.rc1984055542@nixpkgs.nixlore.dev>
In-Reply-To: <387662.patch.b7c288a8cb12@nixpkgs.nixlore.dev>
References: <387662@nixpkgs.nixlore.dev> <387662.patch.b7c288a8cb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387662#discussion_r1984055542
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    libXtst
> +  ];
> +
> +  runtimeDependencies = [
> +    curl
> +    libva.out
> +    pciutils
> +  ];

You sure you don't want to wrap the binary? AFAIK, runtimeDependencies only add the libraries to rpath.
 https://github.com/NixOS/nixpkgs/blob/b9a9cd9bbafc4ddfe3d0a9e037aed2d3511d5fdf/doc/hooks/autopatchelf.section.md?plain=1#L5
