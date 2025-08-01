From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Fri, 01 Aug 2025 04:26:01 +0000
Message-ID: <375431.c3142126247@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-3142126247
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#389658](https://github.com/NixOS/nixpkgs/pull/389658) is next, I'll be cleaning up some of the subpackages next. From there, it'll be the final PR for this.

I'm trying to make use of the `patchesFn` introduced in https://github.com/NixOS/nixpkgs/pull/389658 like so via an overlay but it doesn't seem to be applying the patch I added as it isn't triggering a rebuild of `llvmPackages_latest.clang-unwrapped`.

```nix
final: prev: {
  llvmPackages_latest = prev.llvmPackages_latest.override {
    patchesFn = patches:
      patches
      // {
        "llvm/mips-fix.patch" = [
          {
            after = "20";
            path = ./patches/20;
          }
        ];
      };
  };
}


```

Could you give any insight into why this might not be working or if I'm using it incorrectly @RossComputerGuy?
