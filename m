From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: disable incompatible hardening options in cpu bit size cross
Date: Sat, 23 Nov 2024 22:25:12 +0000
Message-ID: <335023.r2456487515@nixpkgs.nixlore.dev>
In-Reply-To: <335023@nixpkgs.nixlore.dev>
References: <335023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335023#pullrequestreview-2456487515
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After further discussion on Matrix, I don’t believe this is the right approach to the problem. The fundamental issue is that we are setting default hardening flags for a different host platform than we’re compiling for. This is essentially a cross‐compilation scenario and so https://github.com/NixOS/nixpkgs/pull/354622 would be a step in the right direction. In this case, it wouldn’t fix it, because we’re using the same wrapped compiler to build for two different architectures. Unfortunately, that is fundamentally broken right now in general. Maintaining a mapping between 64‐ and 32‐bit architectures is also not really something that can make sense in general. I believe the appropriate ways forward are:

* Use an unwrapped compiler to compile the VDSO32 for now; this would work with Clang since it’s natively multi‐target, and with GCC since it’s effectively “dual‐target”. I think this is the most expedient short‐term fix.

* Make it easier to re‐wrap our compilers for different architectures, and use a re‐wrapped compiler.

* Rework our wrappers to work natively multi‐target. This would be the best option but would be a large undertaking.
