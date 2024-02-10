From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ysfx: init at 0-unstable-2022-07-31
Date: Sat, 10 Feb 2024 19:31:10 +0000
Message-ID: <287446.rc1485222468@nixpkgs.nixlore.dev>
In-Reply-To: <287446.patch.8a516b832451@nixpkgs.nixlore.dev>
References: <287446@nixpkgs.nixlore.dev> <287446.patch.8a516b832451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287446#discussion_r1485222468
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rev = "e4a7765e598e9e54dc0f520b7e4416359bee80cc";
> +    hash = "sha256-rWabyCP47vd+EfibBWy6iQY/nFN/OXPNhkuOTSboJaU=";
> +  };
> +
> +  prePatch = ''
> +    rmdir thirdparty/dr_libs
> +    ln -s ${dr_libs} thirdparty/dr_libs
> +  '';

I see it's provided in `ysfx` repo as submodule, it's safe to use newer libs than main program here? Why not `fetchSubmodules = true` on `ysfx` repo?
