From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/lomiri: Add signond for SSO
Date: Sat, 07 Sep 2024 22:01:48 +0000
Message-ID: <340391.patch.eaaca6af9dc8@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/eaaca6af9dc847238c9a4e73ab288af31fda744c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index ed77854cbc1c..344e73feeef1 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -97,6 +97,7 @@ in
           (with pkgs; [
             glib # XDG MIME-related tools identify it as GNOME, add gio for MIME identification to work
             libayatana-common
+            libsForQt5.signond # provides SSO-relevant services, for online accounts settings
             ubports-click
           ])
           # Qt5 qtwebengine is not secure: https://github.com/NixOS/nixpkgs/pull/435067
