From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sun, 13 Jul 2025 12:07:36 +0000
Message-ID: <418819.c3067008579@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3067008579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once the GCC bug is fixed, we can use the same code for both. It would just be a couple additional lines in `ccWrapper_addCVars`. I prefer that to patching Clang.

Edit: Though I’m only thinking about the `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee` version here; if we want to do the uppercasing thing then that’s another matter. But is that important, for macros? I think it’s okay for debug information to pull in the dependencies, right, as long as we can scope this down to macros?
