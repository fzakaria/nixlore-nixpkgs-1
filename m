From: "angela-dang-src" <angela-dang-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Wed, 03 Jul 2024 00:46:33 +0000
Message-ID: <324004.c2204794519@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2204794519
X-GitHub-Login: angela-dang-src
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thomasjm. Switching to `julia_19` fixes the issue for `Distributions`.

However, `nix-shell -p 'julia_19.withPackages [ "StanSample" ]' --show-trace` is currently broken:

exporting https://github.com/DanielVandH/DelaunayTriangulation.jl.git (rev 26eb8e2331b55735c3d305d949aabd7363f07ba7) into /nix/store/3kg5pc715rj2ymzd79ph36dimpzl4shc-DelaunayTriangulation.jl
Initialized empty Git repository in /nix/store/3kg5pc715rj2ymzd79ph36dimpzl4shc-DelaunayTriangulation.jl-26eb8e2/.git/
fatal: could not read Username for 'https://github.com': No such device or address
fatal: could not read Username for 'https://github.com': No such device or address
fatal: could not read Username for 'https://github.com': No such device or address
Unable to checkout 26eb8e2331b55735c3d305d949aabd7363f07ba7 from https://github.com/DanielVandH/DelaunayTriangulation.jl.git.

This works from a Julia instalation in a regular Linux distribution.
