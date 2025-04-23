From: "udontur" <h@hadrian.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] judgel: init at 1.0.0
Date: Wed, 23 Apr 2025 08:23:21 +0000
Message-ID: <401061.patch.0f66fe562488@nixpkgs.nixlore.dev>
In-Reply-To: <401061@nixpkgs.nixlore.dev>
References: <401061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401061/commits/0f66fe562488a6ef76ed011b84b84cb5073c18a7
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/judgel/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ju/judgel/package.nix

diff --git a/pkgs/by-name/ju/judgel/package.nix b/pkgs/by-name/ju/judgel/package.nix
new file mode 100644
index 000000000000..0fb939e7f53b
--- /dev/null
+++ b/pkgs/by-name/ju/judgel/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "judgel";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "udontur";
+    repo = "judgel";
+    tag = "v${version}";
+    hash = "sha256-fIWKPfeSCvEbvLp6J5SMULl4aIfMgCTZHWqst2ihAeE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ./judgel $out/bin/judgel
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple local C++ CLI judge";
+    homepage = "https://github.com/udontur/judgel";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ udontur ];
+    mainProgram = "judgel";
+    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
+  };
+}
+
