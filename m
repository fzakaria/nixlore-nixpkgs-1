From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autofs: enable NIS support
Date: Tue, 22 Oct 2024 19:28:26 +0000
Message-ID: <350538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350538
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current autofs package does not support automounter maps from [NIS](https://en.wikipedia.org/wiki/Network_Information_Service).
The configure script of autofs searches for the header file `rpcsvc/ypclnt.h` file and enables NIS support when it finds it.
Adding the `libnsl.dev` package to `buildInputs` makes the header available during the build process.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Tested against NFS shares from a real NIS server

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350538
base-commit: 4fee2cde561f5a37354d74cd3b34208127eb6f7d
