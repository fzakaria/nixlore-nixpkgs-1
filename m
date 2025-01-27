From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] compactor: fix race condition while installing
Date: Mon, 27 Jan 2025 21:50:09 +0000
Message-ID: <377415.patch.ac31aa678e05@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/ac31aa678e05f23e3c7646e4bcd4bfb97abdee31
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/compactor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
index 0486ade9b512..f729420cee65 100644
--- a/pkgs/applications/networking/compactor/default.nix
+++ b/pkgs/applications/networking/compactor/default.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
     "--with-boost=${boost186.dev}"
   ];
   enableParallelBuilding = true;
+  enableParallelInstalling = false; # race conditions when installing
 
   doCheck = !stdenv.hostPlatform.isDarwin; # check-dnstap.sh failing on Darwin
   nativeCheckInputs = [
