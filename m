From: "danihek" <danihek07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 20:57:08 +0000
Message-ID: <364360.patch.64b5ea8e481a@nixpkgs.nixlore.dev>
In-Reply-To: <364360@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360/commits/64b5ea8e481a379b337ee0959f7e74d6c3e5d6e2
X-GitHub-Login: danihek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hellwal/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/he/hellwal/package.nix

diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
new file mode 100644
index 000000000000..6a35ba738126
--- /dev/null
+++ b/pkgs/by-name/he/hellwal/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hellwal";
+  version = "1.0.2";
+  src = fetchFromGitHub {
+    owner = "danihek";
+    repo = "hellwal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TrqXInoz6OEtS12YmXUILV41IkZW0B4XAAESiU2yMMU=";
+  };
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    install -Dm755 hellwal -t $out/bin
+    mkdir -p $out/share/docs/hellwal
+    cp -r templates themes $out/share/docs/hellwal
+  '';
+  meta = {
+    homepage = "https://github.com/danihek/hellwal";
+    description = "Fast, extensible color palette generator";
+    longDescription = ''
+      Pywal-like color palette generator, but faster and in C.
+    '';
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ danihek ];
+    mainProgram = "hellwal";
+  };
+})
