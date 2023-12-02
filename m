From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nbd: set sysconfdir to /etc
Date: Sat, 02 Dec 2023 17:23:52 +0000
Message-ID: <271718.patch.52f1d9b03ae3@nixpkgs.nixlore.dev>
In-Reply-To: <271718@nixpkgs.nixlore.dev>
References: <271718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271718/commits/52f1d9b03ae38126e7f648634fcad35897f464ed
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nbd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/nbd/default.nix b/pkgs/tools/networking/nbd/default.nix
index c3e714bde84c..d18ee47dff65 100644
--- a/pkgs/tools/networking/nbd/default.nix
+++ b/pkgs/tools/networking/nbd/default.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
     linuxHeaders
   ];
 
+  configureFlags = [
+    "--sysconfdir=/etc"
+  ];
+
   postInstall = ''
     mkdir -p "$out/share/doc/nbd-${version}"
     cp README.md "$out/share/doc/nbd-${version}/"
