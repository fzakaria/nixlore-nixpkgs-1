From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symmetrica: compile with -std=c99
Date: Wed, 18 Sep 2024 20:37:15 +0000
Message-ID: <342275.c2359360406@nixpkgs.nixlore.dev>
In-Reply-To: <342275@nixpkgs.nixlore.dev>
References: <342275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342275#issuecomment-2359360406
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this solution is ideal, even though it feels like a kludge... Symmetrica is quite stable at this point, so I don't think this would let a bug slip through the cracks. When a newer version of Clang/GCC rolls around that promotes this to an error, this can be fixed upstream with help from the maintainers.
(I would suggest adding `-Wno-unsequenced` too for better signal-to-noise in the build logs, but I think Hydra will pass without it.)
