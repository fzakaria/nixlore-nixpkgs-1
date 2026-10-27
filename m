From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] vnote: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:03 +0000
Message-ID: <579597.patch.e3f1fb1e8536@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/e3f1fb1e8536a0c9747aba375461718250e9676e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027092003.OtCTsqWXJY8qAnmTgNYH-6wKmo3GTAudqslIg1XXJJk@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/vn/vnote/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vn/vnote/package.nix b/pkgs/by-name/vn/vnote/package.nix
index 9813e92ec1ea..1e9941db4325 100644
--- a/pkgs/by-name/vn/vnote/package.nix
+++ b/pkgs/by-name/vn/vnote/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
   ];
 
+  postInstall = ''
+    install -Dm644 ../src/data/core/fun.vnote.app.VNote.metainfo.xml -t $out/share/metainfo
+  '';
+
   meta = {
     homepage = "https://vnotex.github.io/vnote";
     description = "Pleasant note-taking platform";
