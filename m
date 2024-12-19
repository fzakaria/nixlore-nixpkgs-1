From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] replaceVars is not needed on setup.sh since 15103e5e5
Date: Thu, 19 Dec 2024 18:53:51 +0000
Message-ID: <366611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366611
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the change in ebd18cf115cc212d9780092e9207e19b800f67a0 on Dec 14, `myEnvFun` no longer evaluates because `replaceVars` is more strict about attempting to replace variables that do not exist in the source file.

This PR removes the replacement of a variable that hasn't existed in `setup.sh` since 2014 (in 15103e5e5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366611
base-commit: 2e0b7d58094be20500158f9bec3d6b3d228a7245
