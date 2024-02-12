From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstack: init at 2.4.6
Date: Mon, 12 Feb 2024 10:31:39 +0000
Message-ID: <288264.patch.0159920e4b98@nixpkgs.nixlore.dev>
In-Reply-To: <288264@nixpkgs.nixlore.dev>
References: <288264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288264/commits/0159920e4b982d8d9548ec0a5c1f772685f12fb0
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pstack/default.nix | 38 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/pstack/default.nix

diff --git a/pkgs/development/tools/pstack/default.nix b/pkgs/development/tools/pstack/default.nix
new file mode 100644
index 000000000000..1d986f3248b3
--- /dev/null
+++ b/pkgs/development/tools/pstack/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, zlib
+, xz
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pstack";
+  version = "2.4.6";
+
+  src = fetchFromGitHub {
+    owner = "peadar";
+    repo = "pstack";
+    rev = "v${version}";
+    hash = "sha256-eM8zmUUijbhrXt7IhwT+IxNSkfpAUfafS9eFKKvUIYQ=";
+  };
+
+  buildInputs = [
+    zlib
+    xz
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "Print stack traces from running processes, or core files.";
+    homepage = "https://github.com/peadar/pstack";
+    changelog = "https://github.com/peadar/pstack/releases/tag/${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ mbalatsko ];
+    mainProgram = "pstack";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0905cbad2961..49bda01aab5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12349,6 +12349,8 @@ with pkgs;
 
   pulumictl = callPackage ../development/tools/pulumictl { };
 
+  pstack = callPackage ../development/tools/pstack { };
+
   pure-prompt = callPackage ../shells/zsh/pure-prompt { };
 
   pv = callPackage ../tools/misc/pv { };
