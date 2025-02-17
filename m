From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 17 Feb 2025 02:07:31 +0000
Message-ID: <367695.c2661795412@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661795412
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Main issue with getting this ready to merge is I haven't worked out what was going wrong with LLVM after rebasing on latest nixpkgs.

> After rebasing on master LLVM build will start failing with
> 
> ```
> /build/llvm-src-18.0.0-4182046534deb851753f0d962146e5176f648893/llvm/include/llvm/IR/Attributes.td:355:1: error: Record `anonymous_0' does not have a field named `AttrName'!
> ```
> 
> Guessing related to [59331c3](https://github.com/NixOS/nixpkgs/commit/59331c3a174455ff68cdaa959dd98a5fd13a6930)
> 
> Diff of llvm dir from working to broken commit when rebasing rocm PR: https://gist.github.com/LunNova/2cefcb9743f19656b8a2d1a37c6e2d94
