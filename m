From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Wed, 26 Feb 2025 09:02:04 +0000
Message-ID: <383768.rc1971194027@nixpkgs.nixlore.dev>
In-Reply-To: <383768.rc1966606569@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.rc1966606569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1971194027
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
> @@ -2,34 +2,44 @@
> [...]
> +    qt6.qtconnectivity
> +    qt6.qttools
> +    qt6.qtserialport
> +    qt6.qtpositioning
> +  ];
> +
> +  patches = [
> +    ./0001-CMake-Deploy-Fix.patch

I submitted an issue to upstream regarding the second patch (Connect Button Fix) since it was also present in the upstream provided AppImage.

I am not planning on telling upstream how to structure their CMake based packaging procedures. I did a quick fix that threw a lot of stuff out that caused issues with the Nix way of handling CMake. But I don't think that this would be suitable for upstream and I don't know a good way to harmonize the Nix and upstream requirements, mainly because I am not aware of the latter.
