From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socat: disable linux-only feature on non-linux
Date: Fri, 21 Feb 2025 19:00:30 +0000
Message-ID: <384011.patch.cfbf6493257f@nixpkgs.nixlore.dev>
In-Reply-To: <384011@nixpkgs.nixlore.dev>
References: <384011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384011/commits/cfbf6493257f391baa82ac7f8953b81e19570b13
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
index 2efbe1244772..ea9e1f9fa238 100644
--- a/pkgs/by-name/so/socat/package.nix
+++ b/pkgs/by-name/so/socat/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
       --replace /sbin/ifconfig ifconfig
   '';
 
+  configureFlags = lib.optionals (!stdenv.hostPlatform.isLinux) [
+    "--disable-posixmq"
+  ];
+
   buildInputs = [
     openssl
     readline
