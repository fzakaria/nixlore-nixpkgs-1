From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dut: init at 0-unstable-2024-07-31
Date: Thu, 11 Jul 2024 10:49:58 +0000
Message-ID: <326282.patch.6066650cb46f@nixpkgs.nixlore.dev>
In-Reply-To: <326282@nixpkgs.nixlore.dev>
References: <326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326282/commits/6066650cb46fd24368506d558b354040a3ad3042
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dut/package.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/du/dut/package.nix

diff --git a/pkgs/by-name/du/dut/package.nix b/pkgs/by-name/du/dut/package.nix
new file mode 100644
index 000000000000..9557adfbe5a5
--- /dev/null
+++ b/pkgs/by-name/du/dut/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+}:
+
+stdenv.mkDerivation {
+  pname = "dut";
+  version = "0-unstable-2024-07-31";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "201984";
+    repo = "dut";
+    rev = "041c6f26162c2286776fac246ddbda312da1563d";
+    hash = "sha256-YrBV5rG9rASI/5pwG3kcHoOvXBHhLJHvFFrvNhmGq2Y=";
+  };
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX="
+  ];
+
+  meta = {
+    platforms = lib.platforms.all;
+    broken = stdenv.isDarwin;
+    description = "A disk usage calculator for Linux";
+    homepage = "https://codeberg.org/201984/dut";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ errnoh ];
+    mainProgram = "dut";
+  };
+}
