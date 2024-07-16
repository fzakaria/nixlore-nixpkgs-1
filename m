From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/release-notes: add entry for xdg default change
Date: Tue, 16 Jul 2024 17:30:21 +0000
Message-ID: <327703.patch.93383f9386ce@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703/commits/93383f9386cea7350e350ebfe684ae5cdb3173fc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 3c6f0ff26fb8..b393cac9c715 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -267,6 +267,9 @@
 
 - `bluemap` has changed the format used to store map tiles, and the database layout has been heavily modified. Upstream recommends a clean reinstallation: <https://github.com/BlueMap-Minecraft/BlueMap/releases/tag/v5.2>. Unless you are using an SQL storage backend, this should only entail deleting the contents of `config.services.bluemap.coreSettings.data` (defaults to `/var/lib/bluemap`) and `config.services.bluemap.webRoot` (defaults to `/var/lib/bluemap/web`).
 
+- `xdg.autostart.enable`, `xdg.icons.enable`, `xdg.menues.enable`, `xdg.mime.enable` and `xdg.sounds.enable` default now to false but all desktop managers in nixpkgs itself activate them.
+  If you roll your own desktop, you might need to enable them explicitly.
+
 - `wstunnel` has had a major version upgrade that entailed rewriting the program in Rust.
   The module was updated to accommodate for breaking changes and breaking changes to the
   module options were minimised as much as possible. Nonetheless, some were inevitable due
