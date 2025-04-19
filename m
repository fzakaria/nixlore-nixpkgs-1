From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Sat, 19 Apr 2025 12:34:49 +0000
Message-ID: <375330.c2816690778@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2816690778
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I came up with a hacky solution

There is no description in the commit message, no comments. It's not possible to tell why removing the `isGnu` condition for openssl is not a problem for other things. The only thing that I can tell is, that the current state of this PR fixes the rebuild script. Is that enough, though? Will random failures pop up again, because the underlying problem has not been solved?

IIUC, the breakage has been caused by adding the `pkgsLLVMLibc` package set to `stage.nix`, which is something that should be easily revertable until this is fixed properly? We might not want to ship `pkgsLLVMLibc` in 25.05 if it has the potential for that breakage.
