From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noah: drop
Date: Sat, 10 May 2025 12:39:10 +0000
Message-ID: <405882.patch.4719d31ebab7@nixpkgs.nixlore.dev>
In-Reply-To: <405882@nixpkgs.nixlore.dev>
References: <405882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405882/commits/4719d31ebab750951f891963216c44c0e1ce4ba0
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package doesn't build, hasn't had a release since 2017, is archived by upstream and doesn't have a nixpkgs maintainer
---
 pkgs/by-name/no/noah/package.nix | 33 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/no/noah/package.nix

diff --git a/pkgs/by-name/no/noah/package.nix b/pkgs/by-name/no/noah/package.nix
deleted file mode 100644
index fe149c20ac72..000000000000
--- a/pkgs/by-name/no/noah/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "noah";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "linux-noah";
-    repo = pname;
-    rev = version;
-    sha256 = "0bivfsgb56kndz61lzjgdcnqlhjikqw89ma0h6f6radyvfzy0vis";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "Bash on Ubuntu on macOS";
-    homepage = "https://github.com/linux-noah/noah";
-    license = [
-      licenses.mit
-      licenses.gpl2Only
-    ];
-    maintainers = [ ];
-    platforms = platforms.darwin;
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c275304bfee..931cd09977ee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1312,6 +1312,7 @@ mapAliases {
 
   nixosTest = testers.nixosTest; # Added 2022-05-05
   nmap-unfree = throw "'nmap-unfree' has been renamed to/replaced by 'nmap'"; # Converted to throw 2024-10-17
+  noah = throw "'noah' has been removed because it was broken and its upstream archived"; # Added 2025-05-10
   nodejs_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed"; # Added 2025-04-23
   nodejs-slim_18 = nodejs_18; # Added 2025-04-23
   corepack_18 = nodejs_18; # Added 2025-04-23
