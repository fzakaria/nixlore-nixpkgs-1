From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] evil-helix: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:22 +0000
Message-ID: <574150.patch.c0aa71df9c2a@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/c0aa71df9c2a69252e24bd782be4ff082ff33410
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ev/evil-helix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
index 176480be9723..e745d73eab3d 100644
--- a/pkgs/by-name/ev/evil-helix/package.nix
+++ b/pkgs/by-name/ev/evil-helix/package.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage (
       installShellCompletion contrib/completion/hx.{bash,fish,zsh}
       mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
       cp contrib/Helix.desktop $out/share/applications
+      install -Dm644 contrib/Helix.appdata.xml $out/share/metainfo/com.helix_editor.Helix.metainfo.xml
       cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
       wrapProgram $out/bin/hx --set HELIX_RUNTIME ${helix.runtime}
     '';
