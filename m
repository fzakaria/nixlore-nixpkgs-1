From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/72] Fix MacOS build (#23)
Date: Tue, 01 Apr 2025 12:36:52 +0000
Message-ID: <395161.patch.c38f232d9d0f@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/c38f232d9d0fe88e1c8a371c4c34d62720a5b724
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a better workaround for https://github.com/actions/setup-python/issues/577
---
 .github/workflows/build.yml | 8 ++++++--
 wfslib                      | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 00b26eba3964..7c2b18d65575 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -52,8 +52,12 @@ jobs:
     - name: Install requirements (MacOS)
       run: |
            brew update
-           # Temporary fix, see https://github.com/orgs/Homebrew/discussions/3895
-           brew install --overwrite python@3.12
+           # Temporary fix, see https://github.com/actions/setup-python/issues/577
+           rm /usr/local/bin/2to3 || true
+           rm /usr/local/bin/idle3 || true
+           rm /usr/local/bin/pydoc3 || true
+           rm /usr/local/bin/python3 || true
+           rm /usr/local/bin/python3-config || true
            brew install llvm
            brew install macfuse
            echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
diff --git a/wfslib b/wfslib
index 3e4ffdce5c07..8304c6ffd51b 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 3e4ffdce5c07e40536e81ab0251f5e2f7f3d3edb
+Subproject commit 8304c6ffd51b816835450b119e8b8817b5843d45
