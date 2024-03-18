From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lib/modules: improve priorities doc comments
Date: Mon, 18 Mar 2024 18:56:40 +0000
Message-ID: <296979.patch.88b0cd245711@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/88b0cd245711c3f126515e6060a5f86cdc73729c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index fcf0188d2b13..31b6a01447ed 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1055,21 +1055,30 @@ let
       inherit priority content;
     };
 
+  # This set contains the conventional override priority values that can be
+  # applied to definitions using `mkOverride`. Pre-applied `mkOverride`
+  # functions following the pattern of `mkPriorityName` also exist for
+  # convenience.
   priorities = {
-    # Priority of options' default values
+    # Priority of options' default values. They get overridden by everything.
     optionDefault = 1500;
-    # Used in config sections of non-user modules to set a default.
-    # (This is not the default priority assigned to values!)
+    # This priority exists to facilitate providing default values inside of
+    # config sections. These may get overridden if they are set with a greater
+    # priority definition elsewhere in much the same way as the optionDefault
+    # priority would but do override optionDefault values. This is *not* the
+    # default priority assigned to values when you don't explicitly provide one.
     configDefault = 1000;
-    # The priority that values get assigned by default around which other
-    # priorities scale. This is the true "default" priority.
+    # This is the priority which definitions get assigned by default in config
+    # sections if you don't explicitly provide an override priority. This is the
+    # true "default" priority. The other priorities scale around this value.
     baseline = 100;
-    # image media profiles can be derived by inclusion into host config, hence
-    # needing to override host config, but do allow user to mkForce
+    # Image media profiles need to override host config in some regards but
+    # should still allow the user to forcibly override them.
     mediaOverride = 60;
     # Forcefully override a value
     force = 50;
-    # Used by ‘nixos-rebuild build-vm’
+    # VM profiles (i.e. `nixos-rebuild build-vm`) need to override some
+    # definitions regardless of the user's config.
     vmOverride = 10;
   };
   mkOptionDefault = mkOverride priorities.optionDefault;
