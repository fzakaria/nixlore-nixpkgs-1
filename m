From: "Oughie" <montgalletsabinpantin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clock-rs: init at 0.1.213
Date: Fri, 10 Jan 2025 12:50:55 +0000
Message-ID: <372638.patch.149b92adb577@nixpkgs.nixlore.dev>
In-Reply-To: <372638@nixpkgs.nixlore.dev>
References: <372638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372638/commits/149b92adb577f4ea1bce205ae5f5c932b4ef5318
X-GitHub-Login: Oughie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  6 +++++
 pkgs/by-name/cl/clock-rs/package.nix | 36 ++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cl/clock-rs/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a3cc89d57ed7..e69513aad045 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17147,6 +17147,12 @@
     githubId = 108072;
     name = "Slawomir Gonet";
   };
+  oughie = {
+    name = "Oughie";
+    email = "oughery@gmail.com";
+    github = "Oughie";
+    githubId = 123173954;
+  };
   ovlach = {
     email = "ondrej@vlach.xyz";
     name = "Ondrej Vlach";
diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
new file mode 100644
index 000000000000..eda88c996aa4
--- /dev/null
+++ b/pkgs/by-name/cl/clock-rs/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "clock-rs";
+  version = "0.1.213";
+
+  src = fetchFromGitHub {
+    owner = "Oughie";
+    repo = "clock-rs";
+    rev = "v${version}";
+    sha256 = "06spnadlgy7902bqhhi6019ay5y55qfrarsfidp938icali9q5pi";
+  };
+
+  cargoHash = "sha256-ir/IwhREheMSdElLYqp3/zHE54BMAK5/7f5/wyTd1yc=";
+
+  meta = with lib; {
+    description = "A modern, digital clock that effortlessly runs in your terminal.";
+    longDescription = ''
+      clock-rs is a terminal-based clock written in Rust, designed to be a new alternative to tty-clock.
+      It supports all major platforms and offers several improvements, which include:
+
+      The use of a single configuration file to manage its settings, with the ability to overwrite them through the command line,
+      Many additional features such as a timer and a stopwatch,
+      And greater flexibility as well as better user experience!
+    '';
+    homepage = "https://github.com/Oughie/clock-rs";
+    license = licenses.asl20;
+    mainProgram = "clock-rs";
+    maintainers = [ maintainers.Oughie ];
+    platforms = platforms.all;
+  };
+}
