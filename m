From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 22:44:24 +0000
Message-ID: <403106.c2843596806@nixpkgs.nixlore.dev>
In-Reply-To: <403106@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#issuecomment-2843596806
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this beg the question of whether `rocmPackages.clr.meta.platforms` is _correct_, given it has some unsupported transitives?

I.e., is this line correct? https://github.com/NixOS/nixpkgs/blob/46e634be05ce9dc6d4db8e664515ba10b78151ae/pkgs/development/rocm-modules/6/clr/default.nix#L284

---

Or maybe `rocmPackages.clr` is often useable on the listed platforms, but _some parts of it_ are not? e.g., some binaries in the package work on any linux platform, but one or two only work on x86_64?

Maybe I'm not understanding the issue, but it feels odd to me that a package wouldn't work on a platform it claims to support; even if the _underlying issue_ is with a transitive, it still affects `rocmPackages.clr`, right?
