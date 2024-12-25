From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 25 Dec 2024 20:13:12 +0000
Message-ID: <367695.c2561991222@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2561991222
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use this PR via overlay
```
rocmPackages = inputs.nixpkgs-rocm.legacyPackages."${final.system}".rocmPackages;
```
But got a collision when building ollama
```
    ollama = {
      enable = true;
      acceleration = "rocm";
      rocmOverrideGfx = "10.3.0";
    };
```

```
error: builder for '/nix/store/56lg7l3hbwvyf9b026xdyk0zrf24fyw8-rocm-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/iyc18np8p0c4abw3xq0h65f0qil3qjp7-rocm-clang/llvm/bin/ld.lld' and `/nix/store/wxpnkzvsydgnybkknkipjcdp0pd1m05i-clr-6.3.1/llvm/bin/ld.lld'
```

But overall it seems to be building without errors. When not using ollama I was able to rebuild my system without errors.
