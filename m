From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe-cli: init at 0.2.2beta-unstable-2022-01-05
Date: Sat, 04 Nov 2023 05:49:12 +0000
Message-ID: <265393.patch.6ed81b65e2db@nixpkgs.nixlore.dev>
In-Reply-To: <265393@nixpkgs.nixlore.dev>
References: <265393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265393/commits/6ed81b65e2db054956fc5ddd842ee871d5fa8651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pwsafe - commandline tool compatible with Counterpane's Passwordsafe
https://github.com/nsd20463/pwsafe
---
 pkgs/by-name/pw/pwsafe-cli/package.nix | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pw/pwsafe-cli/package.nix

diff --git a/pkgs/by-name/pw/pwsafe-cli/package.nix b/pkgs/by-name/pw/pwsafe-cli/package.nix
new file mode 100644
index 000000000000..4bd797f05f42
--- /dev/null
+++ b/pkgs/by-name/pw/pwsafe-cli/package.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, autoreconfHook
+, fetchFromGitHub
+, libX11
+, libXmu
+, withX11 ? true
+, openssl
+, testers
+}:
+
+let
+  baseVersion = "0.2.2beta";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pwsafe-cli";
+  version = baseVersion + "-unstable-2022-01-05";
+
+  src = fetchFromGitHub {
+    owner = "nsd20463";
+    repo = "pwsafe";
+    rev = "4bf61c5e7a5ce11cb30cd4cc4ce10291ee12ded9";
+    hash = "sha256-SXYN1aHuLwOvvqTSGZgFeVrAFBCRwYd3qpcnsc/VcXw=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals withX11 [
+    libX11
+    libXmu
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace "${baseVersion}" "${finalAttrs.version}"
+  '';
+
+   doCheck = true;
+
+   passthru.tests.version = testers.testVersion {
+     package = finalAttrs.finalPackage;
+   };
+
+  meta = {
+    description = "encrypted password database manager";
+    homepage = "https://github.com/nsd20463/pwsafe";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "pwsafe";
+    maintainers = with lib.maintainers; [ robert-manchester ];
+    platforms = lib.platforms.unix;
+  };
+})
