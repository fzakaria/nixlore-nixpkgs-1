From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Mon, 31 Mar 2025 13:20:07 +0000
Message-ID: <393213.c2766208393@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2766208393
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy, I think GHC won't trip over the version.

[ghc_llvm_target.m4](https://gitlab.haskell.org/ghc/ghc/-/blob/master/m4/ghc_llvm_target.m4?ref_type=heads#L19-28), reproduced here because I think the forge may require registration.

```m4
    # apple is a bit about their naming scheme for
    # aarch64; and clang on macOS doesn't know that
    # aarch64 would be arm64. So for LLVM we'll need
    # to call it arm64; while we'll refer to it internally
    # as aarch64 for consistency and sanity.
    aarch64-apple-*|arm64-apple-*)
      llvm_target_cpu="arm64"
      GHC_CONVERT_VENDOR([$3],[llvm_target_vendor])
      GHC_CONVERT_OS([$4],[$2],[llvm_target_os])
      ;;
```

And [ghc_convert_os.m4](https://gitlab.haskell.org/ghc/ghc/-/blob/master/m4/ghc_convert_os.m4?ref_type=heads#L38-40), reproduced below.

```m4
      darwin*) # e.g. aarch64-apple-darwin14
        $3="darwin"
        ;;
```

I think these are the relevant parts of the setup, they seem to match both `aarch64` and `arm64`, accepting the former but always outputting the latter and stripping the version off the end.

EDIT: You must've meant the warning coming from Nix instead so nvm.
