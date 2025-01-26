From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: fix cross build if enablePython
Date: Sun, 26 Jan 2025 00:19:56 +0000
Message-ID: <376835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376835
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A working Python interpreter is required to detect the Python version. Otherwise the build output for cross would be `boost_python.so`, while native builds contain `boost_python312.so` or similar.

This is required for cross builds of `python312Packages.pycuda` and certainly more packages.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: cross to aarch64
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376835
base-commit: a69a190f646ac85367419d2fecec17178b84769a
