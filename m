From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: disable `pie` hardening flag on darwin for several packages
Date: Sun, 28 Jul 2024 19:28:11 +0000
Message-ID: <321994.c2254620247@nixpkgs.nixlore.dev>
In-Reply-To: <321994@nixpkgs.nixlore.dev>
References: <321994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321994#issuecomment-2254620247
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something I haven't dug very far into here is how many of these are purely because the warning clang generates about the `pie` flag being ignored in pure compilation invocations causes trouble when the project enables `-Werror`, but that might be a knotty problem to address without e.g. blanket-disabling `-Werror`.

Shouldn’t be too hard to replace the `hardeningDisable`s with `NIX_CFLAGS_COMPILE = "-Wno-error";` and see if they build after that, right? I can try that out if you don’t have the cycles for it.
