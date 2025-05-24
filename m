From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quaternion-qt5: remove
Date: Sat, 24 May 2025 14:20:45 +0000
Message-ID: <410541.patch.e0e95d32a4c5@nixpkgs.nixlore.dev>
In-Reply-To: <410541@nixpkgs.nixlore.dev>
References: <410541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410541/commits/e0e95d32a4c5141730dea633a6e4bcc92320916b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped Qt5 support in v. 0.0.97.1 [^1][^2], although this sadly
wasn't mentioned in the respective changelog [^3].

[^1]: https://github.com/quotient-im/Quaternion/commit/809be4975d6b8c45e1c9acf10d362a0c59e7ff5e
[^2]: https://github.com/quotient-im/libQuotient/releases/tag/0.9.0
[^3]: https://github.com/quotient-im/Quaternion/releases/tag/0.0.97.1

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit 13be7c056b7e2a0b6d8ef4a01ed1187538d95cce)
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a14e15e775e3..fc2f590d21f2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1602,6 +1602,7 @@ mapAliases {
   qtcurve = throw "'qtcurve' has been renamed to/replaced by 'libsForQt5.qtcurve'"; # Converted to throw 2024-10-17
   qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12
   quantum-espresso-mpi = quantum-espresso; # Added 2023-11-23
+  quaternion-qt5 = throw "'quaternion-qt5' has been removed as quaternion dropped Qt5 support with v0.0.97.1"; # Added 2025-05-24
   quickbms = throw "'quickbms' has been removed due to being unmaintained for many years."; # Added 2025-05-17
   quicklispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesABCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6158dbf8cfbe..abc4674a66b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1932,9 +1932,6 @@ with pkgs;
     charles5
     ;
 
-  quaternion-qt5 =
-    libsForQt5.callPackage ../applications/networking/instant-messengers/quaternion
-      { };
   quaternion-qt6 =
     qt6Packages.callPackage ../applications/networking/instant-messengers/quaternion
       { };
