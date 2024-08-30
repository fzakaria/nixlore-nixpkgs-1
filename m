From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lprint: init at 1.2.0
Date: Fri, 30 Aug 2024 10:20:25 +0000
Message-ID: <338374.patch.ac713542a0c9@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/ac713542a0c9d69aa43e3c28f9ef09b361d79432
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/lprint/default.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/applications/printing/lprint/default.nix

diff --git a/pkgs/applications/printing/lprint/default.nix b/pkgs/applications/printing/lprint/default.nix
new file mode 100644
index 000000000000..a1c018df3a1a
--- /dev/null
+++ b/pkgs/applications/printing/lprint/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  pappl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lprint";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = "lprint";
+    rev = "v${version}";
+    hash = "sha256-KgwjYtHbVnAOxzKOevhcohRcsKFsDdYLqrQ2wCc4AVU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ pappl ];
+
+  meta = with lib; {
+    description = "Label Printer Application";
+    homepage = "https://www.msweet.org/lprint";
+    changelog = "https://github.com/michaelrsweet/lprint/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
