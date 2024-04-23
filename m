From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Tue, 23 Apr 2024 08:36:07 +0000
Message-ID: <303872.rc1575870196@nixpkgs.nixlore.dev>
In-Reply-To: <303872.rc1575447745@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.rc1575447745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1575870196
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qt5.qttools
> +    extra-cmake-modules
> +  ];
> +  buildInputs = [
> +    libsepol
> +    seadrive-fuse
> +    qt5.qtwebengine
> +  ] ++ seadrive-fuse.buildInputs;

(fwiw I was the one telling to do so)

I'd argue that this reduces redundancy, a change in the deps of `-fuse` is likely to affect `-gui` as well I think.
