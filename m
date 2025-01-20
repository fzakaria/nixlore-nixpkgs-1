From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Mon, 20 Jan 2025 05:53:23 +0000
Message-ID: <375030.rc1921832446@nixpkgs.nixlore.dev>
In-Reply-To: <375030.patch.f09aabfa6745@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev> <375030.patch.f09aabfa6745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r1921832446
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix

With Clang being the default/requirement now, it'd probably be a good idea to implement [this](https://github.com/NixOS/nixpkgs/pull/353576/files#r1827189312) suggestion from https://github.com/NixOS/nixpkgs/pull/353576

I think something like the following should work and not affect previous versions. Everything built and tests ran just fine on my end
```diff
-      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))
+      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && (lib.versionAtLeast version "2.92.0" && !stdenv.hostPlatform.isDarwin || stdenv.cc.isGNU)))
```

`pkgsLLVM.lix` should also be fixed after https://gerrit.lix.systems/c/lix/+/2286 (though I still wasn't able to build it since `lix-doc` is passing `-lgcc_s` to the compiler now for some reason, but applying the patch to previous versions worked)

Edit: Seems I have stumbled into a landmine here. The `pkgsLLVM` failures are apparently caused by an [upstream Rust bug](https://github.com/rust-lang/rust/issues/55120) that we're currently tracking solutions for in https://github.com/NixOS/nixpkgs/issues/311930; it's nothing to do with Lix. LTO with *only* Clang should still be good to go, though

Edit 2: Opened https://github.com/NixOS/nixpkgs/pull/375267 to flag this in rustc itself. Hopefully no one else will need to come across this unintentionally

Last edit: `pkgsLLVM.pkgsMusl.lix` works after fixing another include snuck in through glibc. All of LLVM should be fine on Linux
