From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] xine-ui: set strictDeps to true
Date: Mon, 09 Sep 2024 16:37:23 +0000
Message-ID: <340813.patch.a2a1553246c2@nixpkgs.nixlore.dev>
In-Reply-To: <340813@nixpkgs.nixlore.dev>
References: <340813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340813/commits/a2a1553246c209bb996e5668749fbdb781fca2e4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xine-ui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index d597c50e3b7f..07777c36ebe6 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     LIRC_LIBS="-L ${lirc}/lib -llirc_client";
   };
 
+  strictDeps = true;
+
   postInstall = ''
     substituteInPlace $out/share/applications/xine.desktop \
       --replace "MimeType=;" "MimeType="
