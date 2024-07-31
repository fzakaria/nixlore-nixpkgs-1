From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] blasfeo: init at 0.1.3
Date: Wed, 31 Jul 2024 17:47:54 +0000
Message-ID: <331343.patch.640f5d612beb@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/640f5d612bebe755f2a69992fff7d23a8d2a8fd5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blasfeo/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/bl/blasfeo/package.nix

diff --git a/pkgs/by-name/bl/blasfeo/package.nix b/pkgs/by-name/bl/blasfeo/package.nix
new file mode 100644
index 000000000000..d11e9b559309
--- /dev/null
+++ b/pkgs/by-name/bl/blasfeo/package.nix
@@ -0,0 +1,31 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  withTarget ? "GENERIC",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blasfeo";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "giaf";
+    repo = "blasfeo";
+    rev = finalAttrs.version;
+    hash = "sha256-e8InqyUMWRdL4CBHUOtrZkuabaTLiNPMNPRCnWzWkQ4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DTARGET=${withTarget}" ];
+
+  meta = {
+    description = "Basic linear algebra subroutines for embedded optimization";
+    homepage = "https://github.com/giaf/blasfeo";
+    changelog = "https://github.com/giaf/blasfeo/blob/${finalAttrs.version}/Changelog.txt";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
