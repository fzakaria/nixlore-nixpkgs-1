From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 01 Sep 2025 12:24:58 +0000
Message-ID: <422562.r3169104992@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#pullrequestreview-3169104992
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm happy to report that with this, gepetto-gui is able to display robots with collada meshes, eg:

- switch to this PR
- [remove qtwebengine from pythonqt to fix it](https://github.com/NixOS/nixpkgs/pull/437521)
- replace `openscenegraph` with `openscenegraph.override { colladaSupport = true; }` in gepetto-viewer as it is done in openmw
- `nix-shell -I nixpkgs=. -p 'python3.withPackages(p: [p.example-robot-data p.gepetto-gui])'`
- run `gepetto-gui &` and `python -m example_robot_data romeo` (talos works without collada-dom, but not romeo)

Thanks for the work !

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
