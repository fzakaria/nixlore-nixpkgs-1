From: "Mattys Gervais" <mattysgervais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonup-rs: init 0.8.2
Date: Mon, 01 Apr 2024 14:40:37 +0000
Message-ID: <300714.patch.701738af26f6@nixpkgs.nixlore.dev>
In-Reply-To: <300714@nixpkgs.nixlore.dev>
References: <300714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300714/commits/701738af26f64e28508bb955c9bc50f539ef8a38
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonup-rs/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonup-rs/package.nix

diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
new file mode 100644
index 000000000000..780aa8265fdb
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-rs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "protonup-rs";
+  version = "0.8.2";
+  mainProgram = "protonup-rs";
+
+  src = fetchFromGitHub {
+    owner = "auyer";
+    repo = "Protonup-rs";
+    rev = "v${version}";
+    hash = "sha256-nBSrY4DAHRphzJ3VfausBAJcLKNxSVR0VNSzWreCs8E=";
+  };
+
+  cargoHash = "sha256-nzwWYHMY3IMi3S+x1IqHpaZks9Tv5saFJTWect62elg=";
+
+  # Can't seem to pass these tests? Network access?
+  # github::tests::test_get_release, github::tests::test_list_releases
+  checkFlags = [ "--skip={github::tests::test_get_release, github::tests::test_list_releases}" ];
+
+  meta = with lib; {
+    description = "Lib, CLI and GUI(wip) program to automate the installation and update of Proton-GE";
+    homepage = "https://github.com/auyer/Protonup-rs/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ liperium ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
