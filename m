From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] powershell: remove references to deprecated `darwin.Libsystem` stub
Date: Mon, 21 Apr 2025 00:05:07 +0000
Message-ID: <400424.patch.bdd6ffba5de1@nixpkgs.nixlore.dev>
In-Reply-To: <400424@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424/commits/bdd6ffba5de1b3b7f79bd373115c776532fb2d8d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index 8d1366db9651..ef70622303d3 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -10,7 +10,6 @@
   libuuid,
   libunwind,
   openssl,
-  darwin,
   lttng-ust,
   pam,
   testers,
@@ -59,9 +58,6 @@ stdenv.mkDerivation rec {
       libunwind
       openssl
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.Libsystem
-    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       lttng-ust
       pam
