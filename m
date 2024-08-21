From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ptext: init at 0-usnable-2024-08-19
Date: Wed, 21 Aug 2024 20:19:42 +0000
Message-ID: <336396.patch.415a9419f658@nixpkgs.nixlore.dev>
In-Reply-To: <336396@nixpkgs.nixlore.dev>
References: <336396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336396/commits/415a9419f65804f01ddf3307c5682905ddadd1d3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptext/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pt/ptext/package.nix

diff --git a/pkgs/by-name/pt/ptext/package.nix b/pkgs/by-name/pt/ptext/package.nix
new file mode 100644
index 000000000000..362ddd7be961
--- /dev/null
+++ b/pkgs/by-name/pt/ptext/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "ptext";
+  version = "0-unstable-2024-08-19";
+
+  src = fetchFromGitHub {
+    owner = "proh14";
+    repo = "ptext";
+    rev = "86cc1a165f398bd1f08fc45f2db93d4a9701ab0e";
+    hash = "sha256-bmqQslC/T7dFJwg/ZCevQRpmkVJHRQ++0EV4b88xF6k=";
+  };
+
+  enableParallelBuilding = true;
+  hardeningDisable = [ "fortify" ];
+
+  makeFlags = [
+    "INSTALL_DIR=${placeholder "out"}/bin"
+    "MANPAGE_INSTALL_DIR=${placeholder "out"}/share/man/man1"
+  ];
+
+  preInstall = "mkdir -p $out/{bin,share/man/man1}";
+
+  meta = {
+    description = "Nano like text editor built with pure C ";
+    homepage = "https://github.com/proh14/ptext";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.linux;
+  };
+}
