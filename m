From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Fri, 01 Aug 2025 16:13:26 +0000
Message-ID: <375431.c3145089869@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-3145089869
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had actually expected patchesFn to apply through to the inner packages as well (if it does not, what is it for?). If it did, the signature as defined doesn't look at first glance as though it has enough information to be able to target patches at specific packages.

The key literally doesn't matter what it's set to in the set, it just makes it more organized for `getVersionFile` & the directory structure.

> can I ask what you have in mind in terms of solving 'make llvmPackages more easily overridable'?

A big one was commonifying everything but the next thing will be ditching the current way it splices and go with how GCC NG does it. GCC NG is a good example of how things will be structured.

Another big change will be the toolchain attributes since we won't have to mangle in `nixSupport`. The CC wrapper will just take attributes for the various components.

> * the need to write something like `llvmPackages = let tools = super.llvmPackages.tools.extend ...; libraries = ...; in { inherit tools libraries; } // tools // libraries;` it feels like it should be easier to say, apply a patch to clang or compiler-rt.

Yes so you'll only need to overlay the original attribute which is the versioned one. `libraries` and `tools` will go away because those just don't handle overrides correcy.

> * `llvm` is defined as `libllvm`, so if you apply an override to llvm you're actually not overriding libllvm, which is what gets used by various other builds such as clang.

My intention here is the lib aliases will go away to better handle splicing & overrides since overrides don't work on aliases.

> * `llvmPackages` is defined as `some other llvmPackages`, so if you override `llvmPackages`, but there is something picking up `llvmPackages_20`, then you might still see references to the non-overridden `llvmPackages_20` floating around.

Because it is essentially an alias. GCC NG even has this problem, I tried finding an alternative solution but none would work. The solution is to only override the original and not the alias.
