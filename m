From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang -nostdinc` generates spurious unuused command line argument warnings
Date: Thu, 14 Aug 2025 05:13:32 +0000
Message-ID: <368850.c3186923233@nixpkgs.nixlore.dev>
In-Reply-To: <368850@nixpkgs.nixlore.dev>
References: <368850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368850#issuecomment-3186923233
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a proper fix to this?

The proper fix is to modify the `cc` wrapper but someone needs to submit and merge a PR for that.

But you can override `llvmPackages` with an overlay as a workaround:

```nix
_final: prev:
{
  llvmPackages = prev.llvmPackages // {
    stdenv = prev.llvmPackages.stdenv // {
      mkDerivation =
        attrs:
        (prev.llvmPackages.stdenv.mkDerivation attrs).overrideAttrs (this: {
          env = (this.env or { }) // {
            # Fix `--target` spam.
            NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = 1;
            # Fix `-nostdinc` warnings.
            NIX_CFLAGS_COMPILE = prev.lib.concatStringsSep " " [
              (this.env.NIX_CFLAGS_COMPILE or "")
              "-Wno-unused-command-line-argument"
            ];
          };
        });
    };
  };
}

```
