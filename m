From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] rainbowcrack: init at 1.8-0kali1
Date: Thu, 15 Feb 2024 07:29:27 +0000
Message-ID: <288975.patch.9ccff693c036@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/9ccff693c036575e7dbb79856b247341f3690b75
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rainbowcrack/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ra/rainbowcrack/package.nix

diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
new file mode 100644
index 000000000000..485a48ae1c6c
--- /dev/null
+++ b/pkgs/by-name/ra/rainbowcrack/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitLab
+, cmake
+, alglib
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "rainbowcrack";
+  version = "1.8-0kali1";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "rainbowcrack";
+    rev = "kali/${version}";
+    hash = "sha256-y6jdFVQSO80YLLOitPAY8TVMUsi58B6+3bFoncwr+Qo=";
+  };
+
+  #nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ alglib ];
+
+  installPhase = ''
+    runHook preinstall
+    mkdir -p $out/{bin,usr/share/rainbowcrack}
+    cp -R *.txt rt* rcrack $out/usr/share/rainbowcrack
+    cp -R debian/helper-script/* $out/bin
+    chmod 755 $out/usr/share/rainbowcrack/rcrack
+    find $out{bin,/usr/share/rainbowcrack} -name "r*" -exec chmod 755 {} \;
+    sed -i 's/\/usr/result\/usr/g' $out/bin/*
+    runHook postinstall
+  '';
+
+  meta = with lib; {
+    description = "Rainbow table generator to be used for cracking password";
+    homepage = "https://gitlab.com/kalilinux/packages/rainbowcrack";
+    maintainers = with maintainers; [ tochiaha ];
+    mainProgram = "rainbowcrack";
+    platforms = platforms.all;
+  };
+}
