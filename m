From: "xd50more" <xd50more@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland support dolphin
Date: Thu, 05 Sep 2024 15:37:59 +0000
Message-ID: <339831.patch.bd388ed963e9@nixpkgs.nixlore.dev>
In-Reply-To: <339831@nixpkgs.nixlore.dev>
References: <339831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339831/commits/bd388ed963e9bb305d84000cdb724e5117374572
X-GitHub-Login: xd50more
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwayland client side is the wayland platform plugin, provides a way to run Qt applications as Wayland clients without this, Qt applications only work on x11/xwayland
---
 pkgs/kde/gear/dolphin/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index eb70e9c9d086..b4ffb9170306 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -1,4 +1,9 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  qtwayland
+}:
 mkKdeDerivation {
   pname = "dolphin";
+
+  extraBuildInputs = [qtwayland];
 }
