From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.discover: mark as broken
Date: Mon, 03 Feb 2025 13:56:38 +0000
Message-ID: <379103.patch.10cc5452978d@nixpkgs.nixlore.dev>
In-Reply-To: <379103@nixpkgs.nixlore.dev>
References: <379103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379103/commits/10cc5452978d5fa679f88d8b4e97dbbdf57cb37b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index aa0d51c00f93..d5a48a11d8dc 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -69,4 +69,8 @@ mkDerivation {
     kxmlgui
     plasma-framework
   ];
+
+  # Incompatible with our current version of fwupd:
+  # error: 'fwupd_release_get_uri' was not declared in this scope
+  meta.broken = true;
 }
