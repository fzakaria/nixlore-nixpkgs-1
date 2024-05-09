From: "Rajas Paranjpe" <52586855+ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cros-ectool: init
Date: Thu, 09 May 2024 05:13:35 +0000
Message-ID: <310276.patch.8cbafb525dd6@nixpkgs.nixlore.dev>
In-Reply-To: <310276@nixpkgs.nixlore.dev>
References: <310276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310276/commits/8cbafb525dd6a770f3f4003983e70179803ae0fd
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++++
 pkgs/by-name/cr/cros-ectool/package.nix | 25 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cr/cros-ectool/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b2cded239a7b..1403a631f599 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3582,6 +3582,12 @@
     githubId = 1118859;
     name = "Scott Worley";
   };
+  ChocolateLoverRaj = {
+    github = "ChocolateLoverRaj";
+    githubId = 52586855;
+    matrix = "@chocolateloverraj:matrix.org";
+    name = "Rajas Paranjpe";
+  };
   choochootrain = {
     email = "hurshal@imap.cc";
     github = "choochootrain";
diff --git a/pkgs/by-name/cr/cros-ectool/package.nix b/pkgs/by-name/cr/cros-ectool/package.nix
new file mode 100644
index 000000000000..c590d0a4a697
--- /dev/null
+++ b/pkgs/by-name/cr/cros-ectool/package.nix
@@ -0,0 +1,25 @@
+{ stdenv, pkgs, lib }:
+
+pkgs.stdenv.mkDerivation rec {
+  name = "cros-ectool";
+  nativeBuildInputs = with pkgs; [ cmake ninja pkg-config libusb libftdi1 ];
+  src = pkgs.fetchFromGitLab {
+    domain = "gitlab.howett.net";
+    owner = "DHowett";
+    repo = "ectool";
+    rev = "39d64fb0e79e874cfe9877af69158fc2520b1a80";
+    hash = "sha256-SHRnyqicFlviBDu3aH+uKVUstVxpIhZV6JSuZOgOwXU=";
+  };
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/ectool $out/bin/ectool
+  '';
+  meta = with lib; {
+    description = "ectool for ChromeOS devices";
+    homepage = "https://gitlab.howett.net/DHowett/ectool";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ChocolateLoverRaj ];
+    platforms = platforms.linux;
+    mainProgram = "ectool";
+  };
+}
