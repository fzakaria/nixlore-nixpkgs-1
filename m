From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Wed, 24 Jul 2024 00:21:59 +0000
Message-ID: <327382.c2246621863@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2246621863
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling with cmake flag `-DUSE_BPF_PROC_IMPL=OFF` also makes it work (with the default `debugfs=off`).
```nix
pkgs.ananicy-cpp.overrideAttrs (prevAttrs: { cmakeFlags = (lib.remove "-DUSE_BPF_PROC_IMPL=ON" prevAttrs.cmakeFlags) ++ [ "-DUSE_BPF_PROC_IMPL=OFF" ]; })
```
