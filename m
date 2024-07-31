From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] revive: ensure go is on the PATH at runtime
Date: Wed, 31 Jul 2024 18:42:20 +0000
Message-ID: <331346.patch.38cfa2e7cc73@nixpkgs.nixlore.dev>
In-Reply-To: <331346@nixpkgs.nixlore.dev>
References: <331346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331346/commits/38cfa2e7cc73b3be42e4af05fed97dd95d950da3
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed due to https://github.com/mgechev/revive/pull/993.
---
 pkgs/development/tools/revive/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
index e08e2876c8fa..a22fc7101e2e 100644
--- a/pkgs/development/tools/revive/default.nix
+++ b/pkgs/development/tools/revive/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, fetchFromGitHub, go, lib, makeWrapper }:
 
 buildGoModule rec {
   pname = "revive";
@@ -33,6 +33,15 @@ buildGoModule rec {
     ldflags+=" -X 'github.com/mgechev/revive/cli.date=$(cat DATE)'"
   '';
 
+  allowGoReference = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/revive \
+      --prefix PATH : ${lib.makeBinPath [ go ]}
+  '';
+
   # The following tests fail when built by nix:
   #
   # $ nix log /nix/store/build-revive.1.3.9.drv | grep FAIL
