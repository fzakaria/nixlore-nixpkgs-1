From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages`fails to build
Date: Mon, 08 Jul 2024 00:28:58 +0000
Message-ID: <324654.c2212670113@nixpkgs.nixlore.dev>
In-Reply-To: <324654@nixpkgs.nixlore.dev>
References: <324654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324654#issuecomment-2212670113
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed now on master. I bisected and found it was fixed by this registry bump: eac352421d185289c24005e21a7d9ad360a55e4f. 

Seems like the failure was because the `DelaunayTriangulation.jl` repo was renamed from `https://github.com/DanielVandH/DelaunayTriangulation.jl.git` to `https://github.com/JuliaGeometry/DelaunayTriangulation.jl.git`. Slightly confused why this caused a failure, as I thought GitHub would provide a redirect from the old URL to the new one. Perhaps Nixpkgs's `fetchFromGitHub` is not following redirects?

Please let me know if you see any other problems.
