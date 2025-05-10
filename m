From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows/check-shell: test aarch64-linux and x86_64-darwin as well
Date: Sat, 10 May 2025 16:57:24 +0000
Message-ID: <405943.patch.a56fa7a4a2e5@nixpkgs.nixlore.dev>
In-Reply-To: <405943@nixpkgs.nixlore.dev>
References: <405943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405943/commits/a56fa7a4a2e5980c32db9ee92f87c845458f2b97
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub has all the different runners, so we can just as well check that
shell.nix works.
---
 .github/workflows/check-shell.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index d148563c4311..1539df0d868b 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -16,6 +16,10 @@ jobs:
         include:
           - runner: ubuntu-24.04
             system: x86_64-linux
+          - runner: ubuntu-24.04-arm
+            system: aarch64-linux
+          - runner: macos-13
+            system: x86_64-darwin
           - runner: macos-14
             system: aarch64-darwin
 
