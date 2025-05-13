From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildMozillaMach: update nss version range
Date: Tue, 13 May 2025 15:07:09 +0000
Message-ID: <406768.patch.f3c8d9231b07@nixpkgs.nixlore.dev>
In-Reply-To: <406768@nixpkgs.nixlore.dev>
References: <406768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406768/commits/f3c8d9231b07edf3a740a579e8ee93724972bd00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building Firefox ESR with the latest NSS version generally works
we and upstream actually prefer using the ESR versions together.

(cherry picked from commit 63a1d0d0f95af5e167361e79a44e1efd3cdce883)
---
 pkgs/applications/networking/browsers/firefox/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 6310fe0d15e1..f04c01c8de30 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -560,7 +560,7 @@ buildStdenv.mkDerivation {
     ++ lib.optionals (lib.versionOlder version "136") [ libpng ]
     ++ [
       (
-        if (lib.versionAtLeast version "116") then nss_latest else nss_esr # 3.90
+        if (lib.versionAtLeast version "129") then nss_latest else nss_esr # 3.90
       )
     ]
     ++ lib.optional alsaSupport alsa-lib
