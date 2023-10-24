From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainbowcrack: init at 1.8-0kali1
Date: Tue, 24 Oct 2023 02:55:15 +0000
Message-ID: <263057.patch.a7e7b4d40ba8@nixpkgs.nixlore.dev>
In-Reply-To: <263057@nixpkgs.nixlore.dev>
References: <263057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263057/commits/a7e7b4d40ba83ddc9ef7ed4b6a3807094d01d9b2
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rainbowcrack/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ra/rainbowcrack/package.nix

diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
new file mode 100644
index 000000000000..28d569282eb0
--- /dev/null
+++ b/pkgs/by-name/ra/rainbowcrack/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitLab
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
+  installPhase = ''
+    runHook preinstall
+    mkdir -p $out/bin
+    cp -r * $out/bin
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
