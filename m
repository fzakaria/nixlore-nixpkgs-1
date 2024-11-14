From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 14 Nov 2024 04:28:17 +0000
Message-ID: <355116.rc1841543109@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1837104371@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1837104371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1841543109
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    cups
> +    unixODBC
> +    libxcrypt-legacy
> +    old_hwloc
> +    nss
> +    nspr
> +  ];
> +  autoPatchelfIgnoreMissingDeps = [ "libhwloc.so.5" ];

After investigating, and realizing that removing the old hwloc stopped it from building, it looks like there is just one link to an old version of that library somewhere, and wherever else it is used in the this software uses the newer version, so I think it's probably fine to leave it like this unless someone runs into an issue.

The old version is linked in `tbb`, which it looks like is prebuilt in slicer(even in the source tree) so it might be possible to replace that with what's already in nixpkgs, but I'm not quite sure if I have the time to try that right now.
