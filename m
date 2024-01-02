From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotspot: build against Konsole
Date: Tue, 02 Jan 2024 17:52:08 +0000
Message-ID: <278318.patch.8f519d86e070@nixpkgs.nixlore.dev>
In-Reply-To: <278318@nixpkgs.nixlore.dev>
References: <278318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278318/commits/8f519d86e07008e9fa7b64a62dc073ab7a0685d0
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Hotspot does not find konsolepart at runtime, user experience is degraded
because the program output goes into a simple text field. Instead of relying on
it being leaked in from the system, let it get picked up by the wrapper.
---
 pkgs/development/tools/analysis/hotspot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index bbf91ec28fb4..635e32f220c6 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -9,6 +9,7 @@
 , kio
 , kitemmodels
 , kitemviews
+, konsole
 , kparts
 , kwindowsystem
 , libelf
@@ -43,6 +44,7 @@ mkDerivation rec {
     kio
     kitemmodels
     kitemviews
+    konsole
     kparts
     kwindowsystem
     libelf
