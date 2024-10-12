From: "miampf" <miampf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth-blahaj-theme: init at 1.0.0
Date: Sat, 12 Oct 2024 09:40:06 +0000
Message-ID: <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
In-Reply-To: <348061@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061/commits/78d00070372b978dfd3140ef3f68c10ab093601b
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plymouth-blahaj-theme/package.nix      | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pl/plymouth-blahaj-theme/package.nix

diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
new file mode 100644
index 000000000000..fa5a829a7b30
--- /dev/null
+++ b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "plymouth-blahaj-theme";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/190n/plymouth-blahaj/releases/download/v${version}/blahaj.tar.gz";
+    sha256 = "sha256-JSCu/3SK1FlSiRwxnjQvHtPGGkPc6u/YjaoIvw0PU8A=";
+  };
+
+  patchPhase = ''
+    runHook prePatch
+
+    shopt -s extglob
+
+    # deal with all the non ascii stuff
+    mv !(*([[:graph:]])) blahaj.plymouth
+    sed -i 's/\xc3\xa5/a/g' blahaj.plymouth
+    sed -i 's/\xc3\x85/A/g' blahaj.plymouth
+
+    runHook postPatch
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plymouth/themes/blahaj
+    cp * $out/share/plymouth/themes/blahaj
+    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plymouth theme featuring IKEA's 1m soft toy shark";
+    homepage = "https://github.com/190n/plymouth-blahaj";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ miampf ];
+  };
+}
