From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Sun, 16 Feb 2025 18:29:39 +0000
Message-ID: <375030.rc1957385937@nixpkgs.nixlore.dev>
In-Reply-To: <375030.rc1921832446@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev> <375030.rc1921832446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r1957385937
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix

> I was definitely able to build with LTO on Darwin, what is happening?

LTO is currently disabled broadly on Clang due to https://github.com/NixOS/nixpkgs/issues/337036, which was theorized in https://github.com/NixOS/nixpkgs/pull/353576 to be the result of potential UB in Darwin or LLVM generally -- and since I've built Lix 2.91 against Clang + libcxx on Linux before, we know it can only be the former

I'm not sure if this still an in issue in 2.92 though, as I haven't built it. In the case it does build (against x86_64-darwin specifically) I'd imagine we're probably in the clear and this condition could be changed to a nicer `!stdenv.hostPlatform.isStatic && (lib.versionAtLeast version "2.92.0" || stdenv.cc.isGNU)`
