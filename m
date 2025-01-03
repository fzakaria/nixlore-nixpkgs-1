From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nixos/plasma6: default to Wayland for SDDM
Date: Fri, 03 Jan 2025 13:49:22 +0000
Message-ID: <370606.patch.f3160e4c2f38@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/f3160e4c2f381527bc98cf456bf2446fc480ef42
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While technically still experimental, it seems to produce less
issues than X11 at this point, and there's a weird issue with
X11 setups that we've been unable to track down that really
hurts the new user experience, so let's just go with this.

(cherry picked from commit 7a2cb2ad1573b79c94fb047bd6cdc6fe73726f2a)
---
 nixos/modules/services/desktop-managers/plasma6.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 66b336e82b03..e263fc6ebd8f 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -301,7 +301,10 @@ in
     services.displayManager.sddm = {
       package = kdePackages.sddm;
       theme = mkDefault "breeze";
-      wayland.compositor = "kwin";
+      wayland = mkDefault {
+        enable = true;
+        compositor = "kwin";
+      };
       extraPackages = with kdePackages; [
         breeze-icons
         kirigami
