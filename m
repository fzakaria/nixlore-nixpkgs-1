From: "Kacper Koniuszy" <120419423+kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kpipewire: pull upstream fix for screen recording freezes
Date: Sun, 14 Jul 2024 10:51:23 +0000
Message-ID: <327077.patch.d7d8834c651d@nixpkgs.nixlore.dev>
In-Reply-To: <327077@nixpkgs.nixlore.dev>
References: <327077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327077/commits/d7d8834c651dd78b53d00874ae0a7aff72251bd4
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://bugs.kde.org/show_bug.cgi?id=489434

https://invent.kde.org/plasma/kpipewire/-/commit/1977da38ed25aa15347eb9027cb1fde3d66b075f
---
 pkgs/kde/plasma/kpipewire/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/plasma/kpipewire/default.nix b/pkgs/kde/plasma/kpipewire/default.nix
index c79bfc792d51..4f88f95289a3 100644
--- a/pkgs/kde/plasma/kpipewire/default.nix
+++ b/pkgs/kde/plasma/kpipewire/default.nix
@@ -6,10 +6,20 @@
   ffmpeg,
   mesa,
   libva,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kpipewire";
 
   extraNativeBuildInputs = [pkg-config];
   extraBuildInputs = [qtquick3d pipewire ffmpeg mesa libva];
+
+  patches = [
+    # Fix for 489434: spectacle crash/freeze on finishing recording with PW 1.2+
+    # https://bugs.kde.org/show_bug.cgi?id=489434
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/kpipewire/-/commit/1977da38ed25aa15347eb9027cb1fde3d66b075f.diff";
+      sha256 = "sha256-qAcd1C1AWddn5i0KAq85Ae+pU7ohfdAjOR7jKaNTYSo=";
+    })
+  ];
 }
