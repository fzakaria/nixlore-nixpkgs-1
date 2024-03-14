From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Thu, 14 Mar 2024 08:44:01 +0000
Message-ID: <295600.rc1524462863@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523488823@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523488823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1524462863
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preBuild
> +
> +    pushd internal/frontend/bridge-gui
> +    cmake --build build --verbose
> +    popd
> +
> +    runHook postBuild
> +  '';

I resorted to all this ceremony for finer control, I should have refactored like this after getting it to build. See my latest force pushed commit, it still works!
