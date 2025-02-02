From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support: update `writableTmpDirAsHome`, use `postHooks`
Date: Sun, 02 Feb 2025 20:34:44 +0000
Message-ID: <378927.patch.b5066be9ef10@nixpkgs.nixlore.dev>
In-Reply-To: <378927@nixpkgs.nixlore.dev>
References: <378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378927/commits/b5066be9ef10114805a42594b4aa01ae91d9254e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
