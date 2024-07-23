From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Tue, 23 Jul 2024 10:59:51 +0000
Message-ID: <328937.c2244910602@nixpkgs.nixlore.dev>
In-Reply-To: <328937@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#issuecomment-2244910602
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I am a bit worried about #8567. Have you made any considerations about it?

OK, so I read through that thread and here are my thoughts. It seems like vcpkg is just designed in a bad way. The vcpkg-tool already downloads the source code for the things that it builds. It should also be able to download the vcpkg repo if it’s not already present. Nix already does this when using channels or a `flake.lock` file. The vcpkg-tool should do the same thing.

With that in mind, here’s what I’m thinking. Instead of making Nixpkgs’s current vcpkg package support `builtin-baseline`, create a new package named `vcpkg-auto-clone` (feel free to suggest a better name). When you install `vcpkg-auto-clone`, it will add binary named `vcpkg` to your `PATH`. Here’s what that binary will do:

```
if (~/.vcpkg-auto-clone does not exist)
    git clone https://github.com/microsoft/vcpkg ~/.vcpkg-auto-clone
if (~/.vcpkg-auto-clone/vcpkg does not exist)
    ln -s ${pkgs.vcpkg-tool}/bin/vcpkg ~/.vcpkg-auto-clone/vcpkg
run ~/.vcpkg-auto-clone/vcpkg
```

This `vcpkg-auto-clone` script would allow the vcpkg-tool to be located in a Git repo like it wants to be, but it wouldn’t put that Git repo in the Nix store.

Once we get the `vcpkg-auto-clone` script working, then ideally we would get upstream to fix the vcpkg-tool so that it can download the vcpkg repo automatically.

---

> However, I'm still worried about the way this is fixed. Are there going to be issues with reproducibility and the `.git` directory? Possibly sudden hash mismatches?

It looks like that has already happened. [“vcpkg, vcpkg.passthru.tests on aarch64-linux” succeeded](https://github.com/NixOS/nixpkgs/pull/328937/checks?check_run_id=27725508945), but [“vcpkg, vcpkg.passthru.tests on x86_64-linux” failed because of a hash mismatch](https://github.com/NixOS/nixpkgs/pull/328937/checks?check_run_id=27725526773).
