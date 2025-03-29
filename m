From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smctemp: init at 0.6.0
Date: Sat, 29 Mar 2025 07:21:53 +0000
Message-ID: <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
In-Reply-To: <394206@nixpkgs.nixlore.dev>
References: <394206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394206/commits/6754257b0a35b8daeef90eb808684670d5091ea5
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smctemp/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sm/smctemp/package.nix

diff --git a/pkgs/by-name/sm/smctemp/package.nix b/pkgs/by-name/sm/smctemp/package.nix
new file mode 100644
index 000000000000..d748eb7cfe5f
--- /dev/null
+++ b/pkgs/by-name/sm/smctemp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  darwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smctemp";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "narugit";
+    repo = "smctemp";
+    tag = finalAttrs.version;
+    hash = "sha256-opkE4XYe2x+4TwZ7AZ001NDJ0eC4JXcHwMKzkQA1E0w=";
+  };
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.IOKit
+  ];
+
+  patchPhase = ''
+    substituteInPlace Makefile \
+      --replace-fail 'CXX := g++' 'CXX := c++' \
+      --replace-fail 'CXXFLAGS := -Wall -std=c++17 -g -framework IOKit' \
+                'CXXFLAGS := -Wall -std=c++17 -g -framework IOKit -Wno-deprecated-declarations -Wno-format-security' \
+      --replace-fail 'DEST_PREFIX := /usr/local' 'DEST_PREFIX := $(PREFIX)' \
+      --replace-fail 'PROCESS_IS_TRANSLATED := $(shell sysctl -in sysctl.proc_translated)' \
+                'PROCESS_IS_TRANSLATED := 0'
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "CLI tool to print CPU and GPU temperature on macOS";
+    homepage = "https://github.com/narugit/smctemp";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ ivankovnatsky ];
+    mainProgram = "smctemp";
+  };
+})
