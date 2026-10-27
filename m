From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/42] inochi2d: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:23 +0000
Message-ID: <579597.patch.365340e2d691@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/365340e2d6913b71088da4b4932492bbbf0aee4e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091923.l-uJTT2fGmE2D3_GYpIPm-P59uYx5pKNRqpuhvJA7pM@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/applications/misc/inochi2d/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
index 7841debc7c9b..0b287a5ae6aa 100644
--- a/pkgs/applications/misc/inochi2d/generic.nix
+++ b/pkgs/applications/misc/inochi2d/generic.nix
@@ -118,6 +118,7 @@ buildDubPackage (
 
       mkdir -p $out/share/${pname}
       cp -r out/* $out/share/${pname}
+      install -Dm644 build-aux/linux/${pname}.appdata.xml -t $out/share/metainfo
 
       runHook postInstall
     '';
