From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] build-support: update `writableTmpDirAsHome`, use `postHooks`
Date: Fri, 14 Feb 2025 09:52:37 +0000
Message-ID: <381997.patch.01e2505fe90a@nixpkgs.nixlore.dev>
In-Reply-To: <381997@nixpkgs.nixlore.dev>
References: <381997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381997/commits/01e2505fe90a30126626627d04ca8e228ba99e54
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5066be9ef10114805a42594b4aa01ae91d9254e)
---
 pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
index f63f3499e736..033ed7560a2a 100644
--- a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
+++ b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
@@ -11,5 +11,4 @@ writableTmpDirAsHome () {
     fi
 }
 
-# shellcheck disable=SC2154
-addEnvHooks "$targetOffset" writableTmpDirAsHome
+postHooks+=(writableTmpDirAsHome)
