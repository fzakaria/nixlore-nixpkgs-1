From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] vcard: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:18 +0000
Message-ID: <295499.patch.d990c2ee5b20@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/d990c2ee5b204ce7703745a5542897591d828231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcard/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vc/vcard/package.nix

diff --git a/pkgs/by-name/vc/vcard/package.nix b/pkgs/by-name/vc/vcard/package.nix
new file mode 100644
index 000000000000..e156d06e5e9c
--- /dev/null
+++ b/pkgs/by-name/vc/vcard/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication vcard
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d77b4c36eff..8fead3e983ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17108,8 +17108,6 @@ with pkgs;
 
   vala-lint = callPackage ../development/tools/vala-lint { };
 
-  vcard = python3Packages.toPythonApplication python3Packages.vcard;
-
   inherit (callPackage ../development/compilers/vala { })
     vala_0_56
     vala;
