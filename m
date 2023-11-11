From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-gyp: add missing libtool dependency on Darwin
Date: Sat, 11 Nov 2023 18:46:03 +0000
Message-ID: <266893.patch.e0a610102fa1@nixpkgs.nixlore.dev>
In-Reply-To: <266893@nixpkgs.nixlore.dev>
References: <266893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266893/commits/e0a610102fa1110c8292005f819896e6a1b4654c
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 26b1d43c256e..a8774cff9030 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -171,6 +171,9 @@ final: prev: {
 
   node-gyp = prev.node-gyp.override {
     nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
+    propagatedBuildInputs = lib.optionals stdenv.isDarwin [
+      pkgs.darwin.cctools
+    ];
     # Teach node-gyp to use nodejs headers locally rather that download them form https://nodejs.org.
     # This is important when build nodejs packages in sandbox.
     postInstall = ''
