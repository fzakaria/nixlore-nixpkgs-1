From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkd-dispatcher: fix runtime failure on startup
Date: Sun, 05 May 2024 16:48:05 +0000
Message-ID: <309315.patch.5b05ab2497b9@nixpkgs.nixlore.dev>
In-Reply-To: <309315@nixpkgs.nixlore.dev>
References: <309315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309315/commits/5b05ab2497b91d68e14d717f6848298ce8bbdf21
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error when starting networkd-dispatcher:
```
AttributeError: When using gi.repository you must not import static modules like "gobject". Please change all occurrences of "import gobject" to "from gi.repository import GObject". See: https://bugzilla.gnome.org/show_bug.cgi?id=709183
```
---
 pkgs/tools/networking/networkd-dispatcher/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/networkd-dispatcher/default.nix b/pkgs/tools/networking/networkd-dispatcher/default.nix
index a2a03d1f8404..35eef57c80e1 100644
--- a/pkgs/tools/networking/networkd-dispatcher/default.nix
+++ b/pkgs/tools/networking/networkd-dispatcher/default.nix
@@ -6,6 +6,7 @@
 , asciidoc
 , makeWrapper
 , iw
+, wrapGAppsNoGuiHook
 }:
 
 stdenv.mkDerivation rec {
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     asciidoc
     makeWrapper
     python3Packages.wrapPython
+    wrapGAppsNoGuiHook
   ];
 
   checkInputs = with python3Packages; [
