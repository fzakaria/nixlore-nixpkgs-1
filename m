From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notmuch-mailmover: migrate to pkgs/by-name, format, add updateScript
Date: Mon, 30 Sep 2024 15:11:39 +0000
Message-ID: <345530.patch.42b9d038489b@nixpkgs.nixlore.dev>
In-Reply-To: <345530@nixpkgs.nixlore.dev>
References: <345530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345530/commits/42b9d038489b36c4995cae6ba673fdb095f5699b
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/notmuch/notmuch-mailmover.nix | 40 ----------------
 pkgs/by-name/no/notmuch-mailmover/package.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 47 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
 create mode 100644 pkgs/by-name/no/notmuch-mailmover/package.nix

diff --git a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
deleted file mode 100644
index 3b6d2ee9285f..000000000000
--- a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ notmuch
-, lib
-, fetchFromGitHub
-, rustPlatform
-, installShellFiles
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "notmuch-mailmover";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "michaeladler";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-b+6vQ7m49+9RQ+GA75VgOAJej/2zeu5JAje/OazsEsk=";
-  };
-
-  cargoHash = "sha256-qHSmfR5iUBXq8OQJkGCVA4JnExXisN2OIAVKiVMUaZo=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = [ notmuch ];
-
-  postInstall = ''
-    installManPage share/notmuch-mailmover.1.gz
-    installShellCompletion --cmd notmuch-mailmover \
-      --bash share/notmuch-mailmover.bash \
-      --fish share/notmuch-mailmover.fish \
-      --zsh share/_notmuch-mailmover
-  '';
-
-  meta = with lib; {
-    description = "Application to assign notmuch tagged mails to IMAP folders";
-    mainProgram = "notmuch-mailmover";
-    homepage = "https://github.com/michaeladler/notmuch-mailmover/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ michaeladler archer-65 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notmuch-mailmover/package.nix b/pkgs/by-name/no/notmuch-mailmover/package.nix
new file mode 100644
index 000000000000..cccb07af7796
--- /dev/null
+++ b/pkgs/by-name/no/notmuch-mailmover/package.nix
@@ -0,0 +1,47 @@
+{
+  notmuch,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "notmuch-mailmover";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "michaeladler";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-b+6vQ7m49+9RQ+GA75VgOAJej/2zeu5JAje/OazsEsk=";
+  };
+
+  cargoHash = "sha256-qHSmfR5iUBXq8OQJkGCVA4JnExXisN2OIAVKiVMUaZo=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [ notmuch ];
+
+  postInstall = ''
+    installManPage share/notmuch-mailmover.1.gz
+    installShellCompletion --cmd notmuch-mailmover \
+      --bash share/notmuch-mailmover.bash \
+      --fish share/notmuch-mailmover.fish \
+      --zsh share/_notmuch-mailmover
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Application to assign notmuch tagged mails to IMAP folders";
+    mainProgram = "notmuch-mailmover";
+    homepage = "https://github.com/michaeladler/notmuch-mailmover/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      michaeladler
+      archer-65
+    ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fff5e8a232b1..70aa238415da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31656,7 +31656,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  notmuch-mailmover = callPackage ../applications/networking/mailreaders/notmuch/notmuch-mailmover.nix { };
 
   notmuch-mutt = callPackage ../applications/networking/mailreaders/notmuch/mutt.nix { };
 
