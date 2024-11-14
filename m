From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 14 Nov 2024 02:37:58 +0000
Message-ID: <355116.rc1841483232@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2434928440@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2434928440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1841483232
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  src = fetchzip {
> +    name = "Slicer-${version}-linux-amd64.tar.gz";
> +    url = "http://download.slicer.org/download?os=linux&stability=release&version=${version}";
> +    hash = "sha256-DmJS1yrwJBcAIRnVA8VdsO4u82E1MWX+uvRC+6dEXmM=";
> +    extension = "tar.gz";
> +  };
> +
> +  desktopItems = [

Please move `desktopItems` lower in the file, probably between `installPhase` and `meta` (as it's not a very important attribute, and there's a certain general order that's not codified but expected).
