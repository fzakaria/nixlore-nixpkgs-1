From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 23:17:06 +0000
Message-ID: <357113.c2495078713@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495078713
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to strip off the propagation, you can do so in your nix-shell:

This isn't just problematic for development shells, but also for builds.

I'm using uv in [low level packaging scripts](https://github.com/pyproject-nix/pyproject.nix/blob/master/build/hooks/) (replacing all the nixpkgs python build infra), and `uv` needlessly leaking a Python is extremely problematic.

Uv isn't a Python package. It's a Rust package to build Python.

> If you want to strip off the propagation, you can do so in your nix-shell:

Propagation is only part of the problem, pulling in a Python needlessly is a problem in itself.
