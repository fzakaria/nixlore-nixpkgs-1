From: "pingponghero12" <pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gmsh
Date: Fri, 03 Jan 2025 00:21:56 +0000
Message-ID: <370244.c2568551066@nixpkgs.nixlore.dev>
In-Reply-To: <370244@nixpkgs.nixlore.dev>
References: <370244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370244#issuecomment-2568551066
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I did some backchecking and it seems this issue was with the source code. You can check the patch [here](https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd).

This fix addresses the missing `strptime` function issue during compilation with clang (fix backported from https://github.com/MITIBMxGraph/METIS-GKlib/).

So the gmsh version on Nix is most likely outdated and contains this bug.
