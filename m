From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] helix-unwrapped: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:28 +0000
Message-ID: <574150.patch.fcdee2807573@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/fcdee28075734afb32a547b0065e040478802e49
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/he/helix-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
index fff6eed11b78..a81e74eacdf2 100644
--- a/pkgs/by-name/he/helix-unwrapped/package.nix
+++ b/pkgs/by-name/he/helix-unwrapped/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage (
       installShellCompletion contrib/completion/hx.{bash,fish,zsh}
       mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
       cp contrib/Helix.desktop $out/share/applications/Helix.desktop
+      install -Dm644 contrib/Helix.appdata.xml $out/share/metainfo/com.helix_editor.Helix.metainfo.xml
       cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
       mkdir -p $doc/share/doc
       cp -r ../book-html $doc/share/doc/$name
