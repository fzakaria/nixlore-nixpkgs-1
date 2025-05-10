From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Sat, 10 May 2025 16:51:01 +0000
Message-ID: <405753.rc2083237536@nixpkgs.nixlore.dev>
In-Reply-To: <405753.rc2083141395@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.rc2083141395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2083237536
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  postUnpack = ''
> +    cp ${docfile} source/sdl3/__doc__.py
> +  '';
> +
> +  patches = [
> +    ./no-network-requests.patch

Yeah I don't like that patch either.

Does the setupHook make it work automatically for all users of the lib without having to remember to manually edit every package that uses pysdl3?

Either way, I'm not convinced there is that much value in auto-downloading when using nix? On NixOS the downloaded libs will have broken rpaths left and right and if one were to set up a FHS env or nix-ld I'd imagine they would take the path of less resistance and just download the lib into a virtualenv with uv/pip like upstream intended. And on other systems one would typically use uv/pip for python deps in the first place.
