From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] debian-archive-keyring: init at 2023.4
Date: Sun, 26 Nov 2023 10:24:10 +0000
Message-ID: <270095.patch.8053d43c6434@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/8053d43c6434fc9fffb57ed65fd99b8d03cedcce
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../de/debian-archive-keyring/package.nix     | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/de/debian-archive-keyring/package.nix

diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
new file mode 100644
index 000000000000..a4f8e9ca5cf1
--- /dev/null
+++ b/pkgs/by-name/de/debian-archive-keyring/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, gnupg
+, jetring
+, debian-archive-keyring
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "debian-archive-keyring";
+  version = "2023.4";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "release-team";
+    repo = "${finalAttrs.pname}";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-RjHC4AJ0xyVmELVjX/WBmZYsKWFqcg8F5j+9+18jwj4=";
+  };
+
+  nativeBuildInputs = [
+    gnupg
+    jetring
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  meta = {
+    homepage = "https://packages.debian.org/sid/debian-archive-keyring";
+    description = "GnuPG archive keys of the Debian archive";
+    license = with lib.licenses; [ publicDomain ];
+    maintainers = with lib.maintainers; [ MakiseKurisu ];
+    platforms = lib.platforms.all;
+  };
+})
