From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sat, 20 Jan 2024 04:51:40 +0000
Message-ID: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR attempts to expose a single consistent `stdenv.cc.passthru.libcxx` attribute from which downstream packages (like CUDA) can determine whatever they need to determine about the C++ standard library in use.

Best reviewed one commit at a time; some of the commits are straightforward search-and-replace.

The following PR (which must go to `staging`) may be needed in order to ensure that `${lib.getLib stdenv.cc.cc}/lib` contains the C++ libraries regardless of which compiler is being used:

- https://github.com/NixOS/nixpkgs/pull/282236

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282221
base-commit: 86c28ee650c4393ec1b6f8815a0e1ddc010cd6cb
