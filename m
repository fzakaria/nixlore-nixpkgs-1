From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Fri, 01 Aug 2025 09:00:22 +0000
Message-ID: <375431.c3143798222@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-3143798222
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had actually expected patchesFn to apply through to the inner packages as well (if it does not, what is it for?). If it did, the signature as defined doesn't look at first glance as though it has enough information to be able to target patches at specific packages.

@RossComputerGuy can I ask what you have in mind in terms of solving 'make llvmPackages more easily overridable'?

I perceive a few issues to be:
* in a cross build it can be hard to apply an override at the right build/host/target offset to avoid infinite recursion. For example, if applying an override to compiler-rt.
* the need to write something like `llvmPackages = let tools = super.llvmPackages.tools.extend ...; libraries = ...; in { inherit tools libraries; } // tools // libraries;` it feels like it should be easier to say, apply a patch to clang or compiler-rt.
* it's easy to make a mistake with what you apply an overlay to. 
   * `llvm` is defined as `libllvm`, so if you apply an override to llvm you're actually not overriding libllvm, which is what gets used by various other builds such as clang.
   * `llvmPackages` is defined as `some other llvmPackages`, so if you override `llvmPackages`, but there is something picking up `llvmPackages_20`, then you might still see references to the non-overridden `llvmPackages_20` floating around.
