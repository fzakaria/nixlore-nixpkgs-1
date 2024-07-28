From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 08:57:09 +0000
Message-ID: <318226.c2254402172@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254402172
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i feel like `extra-cmake-modules` shouldn't be propogating cmake, and if it had to, shouldn't it be propogatedNativeBuildInputs? it puts `pkg-config` there too so seems like it is wrong.
https://github.com/NixOS/nixpkgs/blob/55575065f591c8c000412c62bd612a10c9d571cc/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix#L16

i modified the nix script in the PR description to find packages that use `extra-cmake-modules` but don't have a cmake in the nativeBuildInputs. there are 30 or so with no cmake.

as for adding a guard to prevent the setup-hook.sh from running if in the build inputs. seems reasonable, would need to fix the 30 or so packages that aren't including cmake and getting it from `extra-cmake-modules` and fix any packages that are adding cmake to the buildInputs rather than nativeBuildInputs.

> One more thing, since we're bothering these dragons. How is `addEnvHooks "$targetOffset" $callback` any better than looping over `"${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"`?

i am not sure what the difference is. TBH those functions are just like -- magic happens and the buildInputs get passed in and whatever appropriate depsXXYY
