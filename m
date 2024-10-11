From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deterministic-uname: use forPlatform for FreeBSD
Date: Fri, 11 Oct 2024 22:50:36 +0000
Message-ID: <348010.patch.d5bb00455800@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010/commits/d5bb004558003d0e79402edd12a7657ba355c5ac
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deterministic-uname/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
index 9efaa2558bfb..1a4e0a0f089b 100644
--- a/pkgs/build-support/deterministic-uname/default.nix
+++ b/pkgs/build-support/deterministic-uname/default.nix
@@ -31,7 +31,7 @@ substituteAll {
     then "GNU/Linux"
     else if forPlatform.isDarwin
     then "Darwin" # darwin isn't in host-os.m4 so where does this come from?
-    else if stdenv.buildPlatform.isFreeBSD
+    else if forPlatform.isFreeBSD
     then "FreeBSD"
     else "unknown";
 
