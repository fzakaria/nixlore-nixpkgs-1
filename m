From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos_render_docs: fix weird rendered UTF-8 arrows to ASCII ones
Date: Wed, 11 Jun 2025 12:43:30 +0000
Message-ID: <415845.patch.0a050405d432@nixpkgs.nixlore.dev>
In-Reply-To: <415845@nixpkgs.nixlore.dev>
References: <415845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415845/commits/0a050405d4328bc717c66661d4c34432a5170023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have Wezterm and Nerdfonts and even with that the arrows render pretty
strange.
---
 .../src/nixos_render_docs/redirects.py                 | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index 5669b0aa27b4..e8ddfee895ef 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -58,18 +58,18 @@ Keys of the redirects mapping must correspond to some identifier in the source.
 This can happen when an identifier was added, renamed, or removed.
 
     Added new content?
-        $ redirects add-content ❬identifier❭ ❬path❭
+        $ redirects add-content <identifier> <path>
     often:
-        $ redirects add-content ❬identifier❭ index.html
+        $ redirects add-content <identifier> index.html
 
     Moved existing content to a different output path?
-        $ redirects move-content ❬identifier❭ ❬path❭
+        $ redirects move-content <identifier> <path>
 
     Renamed existing identifiers?
-        $ redirects rename-identifier ❬old-identifier❭ ❬new-identifier❭
+        $ redirects rename-identifier <old-identifier> <new-identifier>
 
     Removed content? Redirect to alternatives or relevant release notes.
-        $ redirects remove-and-redirect ❬identifier❭ ❬target-identifier❭
+        $ redirects remove-and-redirect <identifier> <target-identifier>
 
     NOTE: Run the right nix-shell to make this command available.
         Nixpkgs:
