From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serious-sans: init at unstable-2023-09-04
Date: Thu, 23 Nov 2023 23:14:50 +0000
Message-ID: <269519.patch.bcba03343583@nixpkgs.nixlore.dev>
In-Reply-To: <269519@nixpkgs.nixlore.dev>
References: <269519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269519/commits/bcba03343583d6d080a0383674117c3bdf4bfb7b
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serious-sans/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/se/serious-sans/package.nix

diff --git a/pkgs/by-name/se/serious-sans/package.nix b/pkgs/by-name/se/serious-sans/package.nix
new file mode 100644
index 000000000000..004265e4243f
--- /dev/null
+++ b/pkgs/by-name/se/serious-sans/package.nix
@@ -0,0 +1,33 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "serious-sans";
+  version = "unstable-2023-09-04";
+
+  src = fetchFromGitHub {
+    owner = "kaBeech";
+    repo = finalAttrs.pname;
+    rev = "a23f2b303fa3b1ec8788c5abba67b44ca5a3cc0a";
+    hash = "sha256-sPb9ZVDTBaZHT0Q/I9OfP7BMYJXPBiKkebzKgUHNuZM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/serious-sans
+    cp SeriousSans/*/* $out/share/fonts/serious-sans
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/kaBeech/serious-sans";
+    description = "A legible monospace font for playful professionals";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ CobaltCause ];
+    platforms = lib.platforms.all;
+  };
+})
