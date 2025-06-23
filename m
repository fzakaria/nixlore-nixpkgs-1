From: "tanordheim" <tanordheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Mon, 23 Jun 2025 16:35:20 +0000
Message-ID: <419026.c2997148111@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-2997148111
X-GitHub-Login: tanordheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build for me - nor does the `jetbrains.rider` package in nixpkgs unstable. It seems to be due to the issues outlined in #396195. The fix described in https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108 solves it, if I manually override the package like so:

```nix
  pkgs.jetbrains.rider.override {
    libxml2 = pkgs.runCommand "libxml2.so.2" { } ''
      install -Dm555                       \
        ${pkgs.libxml2.out}/lib/libxml2.so \
        $out/lib/libxml2.so.2
    '';
  };
```

Would this be worth upstreaming while you're at it, or should it be a separate PR in that case? I'm on aarch64 (Apple Silicon) for what its worth but the libxml issue doesn't seem architecture dependent.
