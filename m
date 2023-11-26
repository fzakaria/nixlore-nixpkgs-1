From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] jetring: init at 0.31
Date: Sun, 26 Nov 2023 10:24:09 +0000
Message-ID: <270095.patch.38548fadad54@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/38548fadad545864d050b7f7809d48538f279b62
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetring/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/je/jetring/package.nix

diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
new file mode 100644
index 000000000000..ed98d4f689e3
--- /dev/null
+++ b/pkgs/by-name/je/jetring/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, gnupg
+, perl
+, jetring
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jetring";
+  version = "0.31";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "${finalAttrs.pname}";
+    rev = "debian/${finalAttrs.version}";
+    hash = "sha256-IXm0N5HAzm+o5ipULYQQo+VmQ9MbIrwZ+xRD9O6q43A=";
+  };
+
+  buildInputs = [
+    gnupg
+    perl
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    PROGS=(jetring-accept jetring-apply jetring-build jetring-diff
+      jetring-explode jetring-gen jetring-review jetring-signindex
+      jetring-checksum)
+
+    mkdir -p $out/bin/
+    mv "''${PROGS[@]}" $out/bin/
+
+    mkdir -p $out/man/man{1,7}
+    mv *.1 $out/man/man1
+    mv *.7 $out/man/man7
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/sid/jetring";
+    description = "gpg keyring maintenance using changesets";
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = with lib.maintainers; [ MakiseKurisu ];
+    platforms = lib.platforms.all;
+  };
+})
