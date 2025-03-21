From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Fri, 21 Mar 2025 16:11:11 +0000
Message-ID: <391887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yandex-disk binary fails to find libstdc++.so.6 due to incorrect library path resolution. The issue was gcclib was set to ${lib.getLib stdenv.cc.cc}/lib64, but libstdc++.so.6 is in /lib, not /lib64. 
I fixed this and added stdenv.cc.cc to buildInputs to ensure the library is available at runtime.

Closes #391549
Maintainers: @sergei-mironov @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391887
base-commit: 667e1644a77a36dbffdb210baf05aa18df870f00
