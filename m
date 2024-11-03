From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plandex-server: add git to path
Date: Sun, 03 Nov 2024 14:13:31 +0000
Message-ID: <353390.patch.88e1c5d40464@nixpkgs.nixlore.dev>
In-Reply-To: <353390@nixpkgs.nixlore.dev>
References: <353390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353390/commits/88e1c5d40464bb8a0b329efb77e86b963c5e97e8
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `plandex-server` as a service it will panic as it's
unable to find git. Add it to the programs PATH.
---
 pkgs/by-name/pl/plandex-server/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
index a1d0c846eb58..4511a3a518ff 100644
--- a/pkgs/by-name/pl/plandex-server/package.nix
+++ b/pkgs/by-name/pl/plandex-server/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  makeWrapper,
   git,
 }:
 buildGoModule rec {
@@ -24,6 +25,13 @@ buildGoModule rec {
     cp -r migrations $out/migrations
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/plandex-server \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
   nativeCheckInputs = [ git ];
 
   sourceRoot = "${src.name}/app/server";
