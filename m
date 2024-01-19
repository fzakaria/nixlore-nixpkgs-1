From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Fri, 19 Jan 2024 21:25:39 +0000
Message-ID: <262131.c1901136384@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1901136384
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that on release-23.11, a simple c++ program also could not be debugged on aarch64-darwin: https://users.rust-lang.org/t/nix-users-why-arent-debug-symbols-working/101383/4?u=n8henrie

I came across https://github.com/NixOS/nixpkgs/issues/178366, which details how `-no_uuid` can mess up debugging on darwin, and found with `dwarfdump -u` that my c++ executable had no UUID; I didn't have any luck using the overlay in that thread, but I *did* find that the UUID issue has been fixed on unstable (I haven't identified the exact commit, but I imagine it might have been something with @reckenrode's massive project with the darwin stdenv updates); on unstable, `dwarfdump -u` shows a UUID for my c++ executable and it can be debugged with `lldb`.

I was excited at this discovery, thinking that it might also mean that debugging was also fixed for rust, but alas. It *does* show that the resulting binaries have UUIDs on unstable (where as they previously didn't on release-23.11), but `rust-lldb` still fails to identify any symbols.

```console
$ grep '  inputs.nixpkgs.url' flake.nix
  inputs.nixpkgs.url = "github:nixos/nixpkgs/release-23.11";
$ nix build
$ dwarfdump -u result/bin/foo
$
```

In contrast:

```console
$ grep '  inputs.nixpkgs.url' flake.nix
  inputs.nixpkgs.url = "github:nixos/nixpkgs";
$ nix build
$ dwarfdump -u result/bin/foo
UUID: F582DBA9-D54C-3878-987D-DC1C3FAD3908 (arm64) result/bin/foo
```
