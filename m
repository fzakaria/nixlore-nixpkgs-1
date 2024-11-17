From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Sun, 17 Nov 2024 02:15:39 +0000
Message-ID: <355116.rc1845274379@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1837104371@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1837104371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1845274379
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

I got this fixed! I'm not sure if this was the newest version of hwloc that we could use, but it is one that works.
I do need both the current one and the overridden one since one gives `libhwloc.so.5` and the other gives `libhwloc.so.15`.
I'm not sure if there's a version with both or not.
