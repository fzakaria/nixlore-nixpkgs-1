From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1-unstable-2024-08-06 -> 1.1.4
Date: Wed, 30 Oct 2024 21:25:29 +0000
Message-ID: <352454.c2448416231@nixpkgs.nixlore.dev>
In-Reply-To: <352454@nixpkgs.nixlore.dev>
References: <352454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352454#issuecomment-2448416231
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there's a single perfect answer to that, but here are three options that come to mind:

1. https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#usage
2. checkout the branch yourself and do `nix-build -A goxlr-utility`, this results in `./result` that contains the binaries.
3. add the new package to your `/etc/nixos`, for example by creating `pkgs/goxlr-utility` subdirectory where you have the package and cargo lock file and doing something like this:

```
  services.goxlr-utility = {
    enable = true;
    package = pkgs.callPackage pkgs/goxlr-utility {
      speechd-minimal = pkgs.unstable.speechd-minimal;
      rustPlatform = pkgs.unstable.rustPlatform;
    };
  };
```

(the `speechd-minimal` and `rustPlatform` parameters are only needed in the case that your setup uses NixOS 24.05 in which case `speechd-minimal` is not yet included and `rust` is too old version to build current `goxlr-utility`. The syntax `pkgs.unstable` is not default though and requires additional setup or some other way to refer to unstable branch of nixpkgs)

Options 1 & 2 result only in the binaries and you'd need to kill `goxlr-daemon` and run the compiled one instead. Option 3 also requires killing `goxlr-daemon` but launching `goxlr-launcher` would then start the new daemon properly (as would booting the machine).
