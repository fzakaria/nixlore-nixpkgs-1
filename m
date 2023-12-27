From: "x0ba" <dax@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geist-mono: init at 1.1.0
Date: Wed, 27 Dec 2023 19:39:37 +0000
Message-ID: <277161.patch.c63b463a5247@nixpkgs.nixlore.dev>
In-Reply-To: <277161@nixpkgs.nixlore.dev>
References: <277161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277161/commits/c63b463a5247209502021dab37713cbdc4c3231f
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geist-mono/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ge/geist-mono/package.nix

diff --git a/pkgs/by-name/ge/geist-mono/package.nix b/pkgs/by-name/ge/geist-mono/package.nix
new file mode 100644
index 000000000000..1e09513689d6
--- /dev/null
+++ b/pkgs/by-name/ge/geist-mono/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+
+  pname = "geist-mono";
+  version = "1.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/vercel/geist-font/releases/download/${finalAttrs.version}/Geist.Mono.zip";
+    stripRoot = false;
+    hash = "sha256-8I4O2+bJAlUiDIhbyXzAcwXP5qpmHoh4IfrFio7IZN8=";
+  };
+
+  outputs = [ "out" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd Geist.Mono
+    install -Dm644 *.otf -t $out/share/fonts/opentype
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A monospaced font by Vercel's creative community";
+    homepage = "https://vercel.com/font/mono";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ x0ba ];
+    platforms = lib.platforms.all;
+  };
+})
