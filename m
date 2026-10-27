From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/42] librum: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:41 +0000
Message-ID: <579597.patch.5f682a2767f1@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/5f682a2767f143ae5e483264e28466aea133cc23
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091941.8SBdFKrldRMba0OGRuTz6vklSJJFncjFgshvxbwkVuw@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/li/librum/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/librum/package.nix b/pkgs/by-name/li/librum/package.nix
index e790395327d2..5406a61ec540 100644
--- a/pkgs/by-name/li/librum/package.nix
+++ b/pkgs/by-name/li/librum/package.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
   ];
 
+  postInstall = ''
+    install -Dm644 ../com.librumreader.librum.metainfo.xml -t $out/share/metainfo
+  '';
+
   meta = {
     description = "Application designed to make reading enjoyable and straightforward";
     longDescription = ''
