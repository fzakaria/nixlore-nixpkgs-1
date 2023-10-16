From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seclists: init at 2023.3
Date: Mon, 16 Oct 2023 04:39:09 +0000
Message-ID: <261322.patch.c17509a14238@nixpkgs.nixlore.dev>
In-Reply-To: <261322@nixpkgs.nixlore.dev>
References: <261322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261322/commits/c17509a14238e755d277b020da0f0f2e7e5edc94
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 +++++
 pkgs/tools/security/seclists/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/security/seclists/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bfbf5aa4ccaf..42562d477b7b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17664,6 +17664,12 @@
     githubId = 858790;
     name = "Tobias Mayer";
   };
+  tochiaha = {
+    email = "tochiahan@proton.me";
+    github = "Tochiaha";
+    githubId = "74688871";
+    name = "Tochukwu Ahanonu";
+  };
   tokudan = {
     email = "git@danielfrank.net";
     github = "tokudan";
diff --git a/pkgs/tools/security/seclists/default.nix b/pkgs/tools/security/seclists/default.nix
new file mode 100644
index 000000000000..087e281595c9
--- /dev/null
+++ b/pkgs/tools/security/seclists/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "seclists";
+  version = "2023.3";
+
+  src = fetchFromGitHub {
+    owner = "danielmiessler";
+    repo = "SecLists";
+    rev = "2023.3";
+    sha256 = "sha256-mJgCzp8iKzSWf4Tud5xDpnuY4aNJmnEo/hTcuGTaOWM=";
+  };
+
+  # Use a more user-friendly output directory
+  outputs = [ "out" ];
+
+  # Use postInstall to copy the files to the wordlists directory
+  postInstall = ''
+    mkdir -p $out/share/seclists
+    cp -R * $out/share/seclists
+  '';
+
+  meta = with lib; {
+    description = "Collection of useful security lists";
+    homepage = "https://github.com/danielmiessler/SecLists";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tochiaha ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..69edd7d0f253 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42344,4 +42344,6 @@ with pkgs;
   ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
 
   code-maat = callPackage ../development/tools/code-maat {};
+
+  seclists = callPackage ../tools/security/seclists {};
 }
