From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 15 Jul 2024 14:47:43 +0000
Message-ID: <323161.rc1677955972@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1677436382@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1677436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677955972
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -23,8 +23,9 @@ rec {
>  
>      ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>      cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> -    linkerForHost = if shouldUseLLD stdenv.targetPlatform
> -      && !stdenv.cc.bintools.isLLVM
> +    # For wasi: rustc passes lld-flavored args unless the compiler is named "clang". So use lld.

There are other options?

In case you're thinking of just doing
```nix
    linkerForHost = if stdenv.cc.bintools.isLLVM
      then "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}clang"
      else "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}gcc";
    # resp. doing this for all of cc/cxx/linkerForHost
```

that won't work without further adjustments either:

```
  = note: clang: error: unable to execute command: Executable "wasm-ld" doesn't exist!
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

And I really don't now what those adjustments are, or whether they're benign. I've previously looked into whether clang can somehow be taught a different linker command, but couldn't find out anything.

(This would also severely increase the blast radius of this PR…)
