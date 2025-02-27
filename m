From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.firefox-unwrapped
Date: Thu, 27 Feb 2025 05:48:41 +0000
Message-ID: <385466.c2686974595@nixpkgs.nixlore.dev>
In-Reply-To: <385466@nixpkgs.nixlore.dev>
References: <385466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385466#issuecomment-2686974595
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Congrats for filing a low effort issue.

Not a low effort issue.
  
> * Typo in the reproducer

Didn't catch that, woops

> * Incomplete build log that doesn't show the error

Didn't know termbin had a limit. Grepping through the log, this is the problem:
```
3416:  = note: aarch64-unknown-linux-gnu-ld.lld: error: unable to find library -lstdc++
3417:          clang++: error: linker command failed with exit code 1 (use -v to see invocation)
4105:/nix/store/j34khyjjc2i4sxyxfk86bwcxlrz36z6g-libcxx-aarch64-unknown-linux-gnu-19.1.7-dev/include/c++/v1/locale:2458:26: error: no member named 'moz_xrealloc' in namespace 'std'; did you mean simply 'moz_xrealloc'?
```

Edit: `nix log` from a previous attempt and the current attempt appear to truncate before the error. Nix bug?

> Hydra does not build this attribute

I am 1000% aware of that and that does not dismiss this issue

> We build Firefox with llvm/clang exclusively already

`pkgsLLVM` is very different and isn't mutually the same.

> What is it you want to achieve?

My goal is to be able to build a desktop NixOS system with NixOS
