From: "Simone Ruffini" <simone.ruffini.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 17:34:32 +0000
Message-ID: <314652.patch.5991489f9702@nixpkgs.nixlore.dev>
In-Reply-To: <314652@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652/commits/5991489f97028bd6d799015d88fc516ca9c850b1
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srec/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sr/srec/package.nix

diff --git a/pkgs/by-name/sr/srec/package.nix b/pkgs/by-name/sr/srec/package.nix
new file mode 100644
index 000000000000..6da5af5326f5
--- /dev/null
+++ b/pkgs/by-name/sr/srec/package.nix
@@ -0,0 +1,30 @@
+{ lib, clangStdenv, fetchFromGitHub }:
+let
+  pname = "srec";
+  version = "0-unstable-2015-03-06";
+in
+clangStdenv.mkDerivation {
+
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "arkku";
+    repo = "srec";
+    rev = "4bf276fd8abc2b3e57ef0e0b7c44dcacd8d810ee";
+    hash = "sha256-HnQ64CPOA7m4FkMIRI3bx8kySY6uUihVKlfKYqxufSc=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin2srec "$out/bin"
+    cp srec2bin "$out/bin"
+  '';
+
+  meta = {
+    description = "Binaries to convert Motorola SREC (S-Record) hex files";
+    homepage = "https://github.com/arkku/srec";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ simoneruffini ];
+  };
+}
