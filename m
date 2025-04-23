From: "udontur" <h@hadrian.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ossdmk: init at 1.0.0
Date: Wed, 23 Apr 2025 08:13:05 +0000
Message-ID: <401059.patch.deeeea269915@nixpkgs.nixlore.dev>
In-Reply-To: <401059@nixpkgs.nixlore.dev>
References: <401059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401059/commits/deeeea269915da050fc2e7872152177d23baeb80
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ossdmk/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/os/ossdmk/package.nix

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
new file mode 100644
index 000000000000..0bafbfd3a1bd
--- /dev/null
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ossdmk";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "udontur";
+    repo = "ossdmk";
+    tag = "v${version}";
+    hash = "sha256-gWOPkOehSK64XO4hwRKTXjlSkkV/jhhUFlUCb0goEN4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ./ossdmk $out/bin/ossdmk
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ontario Secondary School Diploma (OSSD) Mark Calculator CLI Tool";
+    homepage = "https://github.com/udontur/ossdmk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ udontur ];
+    mainProgram = "ossdmk";
+    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
+  };
+}
\ No newline at end of file
