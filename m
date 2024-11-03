From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JavaFX can not find glassgtk3
Date: Sun, 03 Nov 2024 21:14:50 +0000
Message-ID: <338165.c2453579218@nixpkgs.nixlore.dev>
In-Reply-To: <338165@nixpkgs.nixlore.dev>
References: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165#issuecomment-2453579218
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that the native libraries were not linked correctly because of a false environment setup. I resolved this by simply NOT doing this with nix. The problem with nix here is, that the library installs files to the user folder. But when a program which was installed in the nix store is called, it can not properly resolve the path. I tried using a different jdk (in fact, multiple ones with many different attributes), but as expected, this changed nothing. Editing the library path as proposed by @GHOSCHT could fix this issue, but could potentially create new issues with other projects, because the native libraries that were downloaded from the maven library are not the same as the nix packages. In fact, using SDKMAN partly resolved this issue, but not because it fixed the issues with nix, instead it completely bypassed nix. I have currently solved the problem for myself, even if the solution is rather unattractive, so I am closing the issue. If I find a better solution, I will post it here. And again: simply installing a different jdk did not resolve anything for me, as this issue is not related to the jdk!
