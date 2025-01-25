From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-hist: remove
Date: Sat, 25 Jan 2025 11:44:05 +0000
Message-ID: <376668.patch.e14e3db6951e@nixpkgs.nixlore.dev>
In-Reply-To: <376668@nixpkgs.nixlore.dev>
References: <376668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376668/commits/e14e3db6951e19932635b913e8aad0382c463db9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/sh/shell-hist/package.nix | 30 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shell-hist/package.nix

diff --git a/pkgs/by-name/sh/shell-hist/package.nix b/pkgs/by-name/sh/shell-hist/package.nix
deleted file mode 100644
index f906d7a9b810..000000000000
--- a/pkgs/by-name/sh/shell-hist/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "shell-hist";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "jamesmunns";
-    repo = "shell-hist";
-    rev = "158de8c3908b49530ecd76bf6e65c210f351ef82";
-    sha256 = "0kc128xnnp1d56if70vfv0w3qnwhljhbnvzwwb7hfm3x2m0vqrqf";
-  };
-
-  cargoHash = "sha256-V/smviEa7b+2vyY2dn9MpbITnXw0HpOtPF/RPYB2TKw=";
-
-  meta = with lib; {
-    description = "Inspect your shell history";
-    homepage = "https://github.com/jamesmunns/shell-hist";
-    license = with licenses; [
-      mit # or
-      asl20
-    ];
-    maintainers = [ maintainers.spacekookie ];
-    mainProgram = "shell-hist";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..e3e5df4dbb2b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1232,6 +1232,7 @@ mapAliases {
   sequoia = sequoia-sq; # Added 2023-06-26
   sexp = sexpp; # Added 2023-07-03
   inherit (libsForQt5.mauiPackages) shelf; # added 2022-05-17
+  shell-hist = throw "'shell-hist' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   shipyard = jumppad; # Added 2023-06-06
   siduck76-st = st-snazzy; # Added 2024-12-24
   signal-desktop-beta = throw "signal-desktop-beta has been removed to make the signal-desktop package easier to maintain";
