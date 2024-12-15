From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libthreadar: fix build on Darwin
Date: Sun, 15 Dec 2024 14:14:39 +0000
Message-ID: <365379.patch.51791d4fe91c@nixpkgs.nixlore.dev>
In-Reply-To: <365379@nixpkgs.nixlore.dev>
References: <365379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365379/commits/51791d4fe91cef4054922b76f9ce032f74b2479b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libthreadar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libthreadar/package.nix b/pkgs/by-name/li/libthreadar/package.nix
index 549142ad0d52..080ead869858 100644
--- a/pkgs/by-name/li/libthreadar/package.nix
+++ b/pkgs/by-name/li/libthreadar/package.nix
@@ -14,6 +14,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wJAkIUGK7Ud6n2p1275vNkSx/W7LlgKWXQaDevetPko=";
   };
 
+  postPatch = ''
+    # this field is not present on Darwin, ensure it is zero everywhere
+    substituteInPlace src/thread_signal.cpp \
+      --replace-fail 'sigac.sa_restorer = nullptr;' "" \
+      --replace-fail 'struct sigaction sigac;' 'struct sigaction sigac = {0};'
+  '';
+
   outputs = [
     "out"
     "dev"
