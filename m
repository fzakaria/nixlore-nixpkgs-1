From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: disable test timeouts
Date: Mon, 11 Nov 2024 15:56:26 +0000
Message-ID: <355226.patch.79d0f5d2ea33@nixpkgs.nixlore.dev>
In-Reply-To: <355226@nixpkgs.nixlore.dev>
References: <355226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355226/commits/79d0f5d2ea333d213cda64ec129ddb87cd8f7ed1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build for me.
---
 pkgs/by-name/p1/p11-kit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index b520c7087ba7..83db51f8f3e2 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -60,6 +60,11 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
+  mesonCheckFlags = [
+    # Tests regularly exceed the default timeout on `x86_64-darwin`.
+    "--timeout-multiplier=0"
+  ];
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postPatch = ''
