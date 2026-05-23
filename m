From: "CaueAnjos" <CaueAnjos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling dotnet does not work
Date: Sat, 23 May 2026 19:23:38 +0000
Message-ID: <291773.c4526316841@nixpkgs.nixlore.dev>
In-Reply-To: <291773@nixpkgs.nixlore.dev>
References: <291773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291773#issuecomment-4526316841
X-GitHub-Login: CaueAnjos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.NET cross-compilation for Windows feels incomplete. I recently tried cross-compiling a .NET package for Windows. Since .NET itself has good Windows cross-compilation support, I expected this to work more smoothly in Nix.

I managed to get it working, but only with a hacky override:

```nix id="f3m2k1"
dotnetPkgWin = let
  winPkgs = pkgs.pkgsCross.mingwW64;
in
  winPkgs.callPackage ./dotnetPkg.nix {
    inherit (pkgs) dotnetCorePackages buildDotnetModule;
  };
```

`dotnetPkg.nix` is just a regular `buildDotnetModule`.

From what I understand, `dotnetCorePackages` and `buildDotnetModule` are still coming from the host platform instead of the target platform. Is this expected? Am I doing something wrong?

Another thing I noticed: the generated wrapper uses Bash, but Bash is not normally available on Windows. That makes me wonder how Windows support is supposed to work long-term. The package build itself seems solvable, but the wrapper side looks harder. Wouldn’t it make more sense to generate `.bat` wrappers for Windows targets?

I also tried `x86_64-windows`, with similar results.

Related Discourse thread:
[NixOS Discourse thread](https://discourse.nixos.org/t/net-cross-compilation-for-windows/77739?utm_source=chatgpt.com)
