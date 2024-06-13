From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Add installCheckPhase to lib25519
Date: Thu, 13 Jun 2024 17:37:39 +0000
Message-ID: <319618.patch.4ff24295d967@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/4ff24295d9672d40c5a7a70783267a6210cc048a
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index b16bb40e322d..a854bf980f7f 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation (prev: {
     patchShebangs configure
     patchShebangs scripts-build
   '';
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/lib25519-test
+  '';
 
   # NOTE: librandombytes uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
