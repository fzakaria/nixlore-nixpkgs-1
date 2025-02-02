From: "bryanster" <45668775+bryanster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add evilginx2 package version 3.3.0 for phishing framework
Date: Sun, 02 Feb 2025 17:07:12 +0000
Message-ID: <378877.patch.0b10c9b0145f@nixpkgs.nixlore.dev>
In-Reply-To: <378877@nixpkgs.nixlore.dev>
References: <378877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378877/commits/0b10c9b0145f164e160a3bd896c229968fd8e919
X-GitHub-Login: bryanster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evilginx2/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ev/evilginx2/package.nix

diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
new file mode 100644
index 000000000000..a8807371c1f5
--- /dev/null
+++ b/pkgs/by-name/ev/evilginx2/package.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchzip, unzip, lib }:
+stdenv.mkDerivation {
+  pname = "evilginx2";
+  version = "3.3.0";
+
+  src = fetchzip {
+    url = "https://github.com/kgretzky/evilginx2/releases/download/v3.3.0/evilginx-v3.3.0-linux-64bit.zip";
+    sha256 = "sha256-PXWROzd0Ow3tl0+jHD1PozpN6mbD2lskCTAIQyd50qQ=";
+    stripRoot = false;
+  };
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/bin
+  '';
+  meta = with lib; {
+    description = "a man-in-the-middle attack framework used for phishing login credentials along with session cookies";
+    longDescription = ''
+    **Evilginx** is a man-in-the-middle attack framework used for phishing login credentials along with session cookies, which in turn allows to bypass 2-factor authentication protection.
+
+    This tool is a successor to [Evilginx](https://github.com/kgretzky/evilginx), released in 2017, which used a custom version of nginx HTTP server to provide man-in-the-middle functionality to act as a proxy between a browser and phished website.
+    Present version is fully written in GO as a standalone application, which implements its own HTTP and DNS server, making it extremely easy to set up and use.
+    '';
+    homepage = "https://github.com/kgretzky/evilginx2";
+    license = licenses.bsd3;
+    mainProgram = "evilginx";
+  };
+}
\ No newline at end of file
