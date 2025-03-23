From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sun, 23 Mar 2025 12:35:49 +0000
Message-ID: <355486.c2746187811@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2746187811
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, but is it a good solution when it needs to be done system wide and for gh macos runners?

No. The ideal solution would be to modify `xcrun` to check for the `__xcrun_shim` segment in the binary, but that requires parsing Mach-O, and there’s limited Darwin maintainer bandwidth to make that change at the moment.


> hmm, but is it a good solution when it needs to be done system wide and for gh macos runners? I kinda found a workaround or a fix last night which I can apply at shelhook:
> 
> export PATH=''${PATH//'${pkgs.xcbuild.xcrun}/bin:'/}
> unset DEVELOPER_DIR
> at least this doesnt require a system wide thingi. what do you think?

If you don’t need a nixpkgs toolchain, that’s a pretty common workaround. If you’re using `mkShellNoCC`, you can do the following as well (the SDK is included due to https://github.com/NixOS/nixpkgs/issues/371465). I’ve been using it in a dev shell I set up to use hledger 3.41 and fava.

```nix
mkShellNoCC = pkgs.mkShellNoCC.override {
  stdenv = pkgs.stdenvNoCC.override { extraBuildInputs = [ ]; };
};
```
