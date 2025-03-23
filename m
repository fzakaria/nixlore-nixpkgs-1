From: "rouzwelt" <rouzwelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sun, 23 Mar 2025 12:53:18 +0000
Message-ID: <355486.c2746197399@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2746197399
X-GitHub-Login: rouzwelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. The ideal solution would be to modify `xcrun` to check for the `__xcrun_shim` segment in the binary, but that requires parsing Mach-O, and there’s limited Darwin maintainer bandwidth to make that change at the moment.
> 
> 
> If you don’t need a nixpkgs toolchain, that’s a pretty common workaround. If you’re using `mkShellNoCC`, you can do the following as well (the SDK is included due to [#371465](https://github.com/NixOS/nixpkgs/issues/371465)). I’ve been using it in a dev shell I set up to use hledger 3.41 and fava.
> 
> mkShellNoCC = pkgs.mkShellNoCC.override {
>   stdenv = pkgs.stdenvNoCC.override { extraBuildInputs = [ ]; };
> };

ok thanks for clarification, I guess the shellhook solution works for me atm, but at least now I know of another solution if I ever needed it, I guess this can help others as well.
