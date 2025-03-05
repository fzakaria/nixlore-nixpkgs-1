From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: disable notmuch by default
Date: Wed, 05 Mar 2025 21:30:05 +0000
Message-ID: <387406.patch.396ed9742c2c@nixpkgs.nixlore.dev>
In-Reply-To: <387406@nixpkgs.nixlore.dev>
References: <387406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387406/commits/396ed9742c2c09325fec19a468fe60178b0be600
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md                 | 2 ++
 pkgs/applications/window-managers/i3/status-rust.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index d5799e3d2ef3..58bb1371f1bc 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -36,6 +36,8 @@
 
 - NetBox version 4.0.X available as `netbox_4_0` was removed. Please upgrade to `4.2`.
 
+- `i3status-rust`-package no longer enables `notmuch` by default. It can be enabled via `withNotmuch`.
+
 - Default ICU version updated from 74 to 76
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 8a10f6bb931e..eeddfb58bdf7 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -15,7 +15,7 @@
   pipewire,
   withICUCalendar ? false,
   withPipewire ? true,
-  withNotmuch ? true,
+  withNotmuch ? false,
 }:
 
 rustPlatform.buildRustPackage rec {
