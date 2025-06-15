From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: windsurf: support Windsurf Browser
Date: Sun, 15 Jun 2025 07:55:26 +0000
Message-ID: <416700.c2973570522@nixpkgs.nixlore.dev>
In-Reply-To: <416700@nixpkgs.nixlore.dev>
References: <416700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416700#issuecomment-2973570522
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Detailed Background

NixOS places `ld-linux-x86-64.so.2` in a directory like `/nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/ld-linux-x86-64.so.2`, meaning that precompiled binaries don't run as-is. NixOS has two methods to run precompiled binaries:

- Rewriting the binary using a tool called `patchelf`.
- Creating a root directory compatible with conventional Linux (FHS) and chrooting to it.

We also have to address the non-standard directories where the shared libraries are located.  This can be handled using `patchelf`, chrooting to FHS, or by setting `LD_LIBRARY_PATH`. In all cases, we need to determine exactly which libraries the application depends on.

Using FHS or `LD_LIBRARY_PATH` is a last resort for NixOS. Ideally, we would install the Chrome binary into an immutable directory during the package build process and modify the binary with `patchelf` whenever possible.

## Questions

- Can we get a versioned URL from which Windsurf fetches the Chrome binary?
- Can we put the Chrome binary in an immutable directory?
- What libraries does Windsurf Browser depend on?
