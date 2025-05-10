From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] workflows/check-shell: test aarch64-linux and x86_64-darwin as well
Date: Sat, 10 May 2025 15:32:01 +0000
Message-ID: <405921.patch.28c1cadbfb5c@nixpkgs.nixlore.dev>
In-Reply-To: <405921@nixpkgs.nixlore.dev>
References: <405921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405921/commits/28c1cadbfb5cfe91391fc4052efc5abd7428f348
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
 
