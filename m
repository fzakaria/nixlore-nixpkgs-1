From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sat, 26 Jul 2025 06:56:44 +0000
Message-ID: <418819.c3121405841@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3121405841
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has been causing issues in [our project](https://github.com/huggingface/kernel-builder) which uses CMake/Ninja. For some reason it results in CMake + ninja/make thinking objects are not up-to-date anymore, causing them to be built again in the `installPhase`. Since we use our project to build kernels like flash-attention which can take 1-2 hours, with this change they take 2-4 hours.

I have found it quite hard to debug. Ninja logging does not give much information, but `make -debug=b` gives some strange output that eventually led me to this PR. The output is pretty long, so see the gist below. But it consists of lines like this for (seemingly) each C++ standard library header file:

```
   Must remake target '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm'.
   Successfully remade target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm'.
[...]
   Prerequisite '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm' of target 'CMakeFiles/_relu_acf2ddc_dirty.dir/relu_cuda/relu.cu.o' does not exist.
```

Full make output: https://gist.github.com/danieldk/8b445776745bf44721f3de8c28b6cbaf

If I undo this patch: https://github.com/danieldk/nixpkgs/commit/b8c111896dfa8209c7ea98991b29932d680793e2 , the rebuilds in `installPhase` are gone.

I will try to see if I can make a more minimal example or if I can find a package in nixpkgs that has similar rebuilds in `installPhase`.

My current theory is that some CMake script uses the C preprocessor to find the header dependencies of a file and this change trips it up, making it use the fake paths rather than the real header paths.
