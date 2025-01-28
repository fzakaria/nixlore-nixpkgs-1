From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.rocblas
Date: Tue, 28 Jan 2025 17:50:58 +0000
Message-ID: <376930.c2619687337@nixpkgs.nixlore.dev>
In-Reply-To: <376930@nixpkgs.nixlore.dev>
References: <376930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376930#issuecomment-2619687337
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be greatly appreciated if anybody could produce a functioning workaround, since I myself can only very sporadically spend time on this issue right now.

@mschwaig A comically bad workaround is to add this to the tensile derivation:

```nix
  setupHook = writeText "setup-hook" ''
    export TENSILE_ROCM_ASSEMBLER_PATH="${stdenv.cc.cc}/bin/clang++";
  '';
```

Of course, it would be cleaner to set this variable by creating a wrapper for the binaries in the tensile package (such as `TensileCreateLibrary`), but I couldn't get the wrapper to work. I won't submit the setupHook solution as a PR because I don't have hardware to test it, but feel free to. I only checked that `rocblas` finishes the "Reading logic files: Launching 8 threads for 739 tasks..." part successfully.
