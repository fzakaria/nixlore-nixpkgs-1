From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 28 Mar 2024 14:09:51 +0000
Message-ID: <298388.c2025277448@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2025277448
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question: I want to test rocBLAS through llama.cpp. How do I build a `llama-cpp` that has `rocmSupport` set to `true`?

Should be `llama-cpp.override { rocmSupport = true; }`.

That works as part of some shell or system config. I don't know by without looking it up myself how to do it directly on the command line.
If you do not want touch some file to do this, you can also use the `nix repl`:

```
~/nixpkgs (fix-torch-with-rocm) [1]> nix repl
Welcome to Nix 2.18.1. Type :? for help.

nix-repl> :lf .
nix-repl> legacyPackages.x86_64-linux.llama-cpp.override { rocmSupport = true; }
«derivation /nix/store/p3743v86jviafpvgi53nwrs2bc3gzppn-llama-cpp-2481.drv»

nix-repl> :b legacyPackages.x86_64-linux.llama-cpp.override { rocmSupport = true; }
```
