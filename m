From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.pytest-forked: use pytestFlags
Date: Tue, 08 Oct 2024 00:22:06 +0000
Message-ID: <347194.patch.9bf387aa9d4b@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194/commits/9bf387aa9d4bc4039accab9e301ae2cd9c98b0ca
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-forked/setup-hook.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-forked/setup-hook.sh b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
index 88ccd0aac171..360ddfdfdaf5 100644
--- a/pkgs/development/python-modules/pytest-forked/setup-hook.sh
+++ b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
@@ -1,7 +1,5 @@
 pytestForkedHook() {
-    pytestFlagsArray+=(
-        "--forked"
-    )
+    appendToVar pytestFlags "--forked"
 
     # Using --forked on darwin leads to crashes when fork safety is
     # enabled. This often happens when urllib tries to request proxy
