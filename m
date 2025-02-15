From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] restate: fix check flags
Date: Sat, 15 Feb 2025 19:20:43 +0000
Message-ID: <382395.patch.77ae9cec3114@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/77ae9cec3114e2967a0875205f410b5fd547aa8a
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index 0af310011295..32fbb1324713 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -95,8 +95,8 @@ rustPlatform.buildRustPackage rec {
 
   # Disable flaky tests, see: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2726541403
   checkFlags = [
-    "--skip=replicated_loglet"
-    "--skip=fast_forward_over_trim_gap"
+    "--skip providers::local_loglet::tests::local_loglet_append_after_seal_concurrent"
+    "--skip trim_gap_handling::fast_forward_over_trim_gap"
   ];
 
   passthru = {
