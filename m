From: "Paul Baecher" <pbaecher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stampdf: init at 0.9.0
Date: Sun, 17 Dec 2023 15:33:38 +0000
Message-ID: <275006.patch.e15f92088264@nixpkgs.nixlore.dev>
In-Reply-To: <275006@nixpkgs.nixlore.dev>
References: <275006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275006/commits/e15f92088264682451eb7de041db6dc3a37d9610
X-GitHub-Login: pb-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stampdf/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/st/stampdf/package.nix

diff --git a/pkgs/by-name/st/stampdf/package.nix b/pkgs/by-name/st/stampdf/package.nix
new file mode 100644
index 000000000000..437384323201
--- /dev/null
+++ b/pkgs/by-name/st/stampdf/package.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, lib, jdk, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "stampdf";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/pb-/stampdf/releases/download/0.9.0/stampdf";
+    sha256 = "sha256-hHJ5F9ANh8HoicZbUzWc7ZSHkrQ+ywQex0JAuUK33Xk=";
+  };
+
+  dontUnpack = true;
+
+  buildInputs = [ jdk ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    install -m755 -D $src $out/bin/stampdf
+    wrapProgram $out/bin/stampdf --prefix PATH : ${lib.makeBinPath [ jdk ]}
+  '';
+
+  meta = with lib; {
+    description = "Stamp PDFs with a short textual identifier";
+    homepage = "https://github.com/pb-/stampdf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pb- ];
+    mainProgram = "stampdf";
+  };
+}
