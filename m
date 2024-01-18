From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Thu, 18 Jan 2024 05:43:00 +0000
Message-ID: <281596.c1897837144@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-1897837144
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2fba629f59f3de8cf773ad5fcac782e62a934faa/pkgs/top-level/stage.nix#L265-L278

The Windows case doesn't seem to be covered here, since for MinGW-w64, `config` doesn't use the result from `lib.systems.parse.tripleFromSystem pkgsCross.mingwW64.stdenv.hostPlatform.parsed`, which is `"x86_64-w64-windows-gnu"`. Instead, we have

https://github.com/NixOS/nixpkgs/blob/cefcf19e1c6d4255b2aede5535d04064f6917e9b/lib/systems/examples.nix#L311-L316

So I guess `stdenv.hostPlatform.{config,libc}` should be passed to `crossSystem` conditionally.
