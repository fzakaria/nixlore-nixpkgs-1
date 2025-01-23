From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swayfx-unwrapped
Date: Thu, 23 Jan 2025 18:45:43 +0000
Message-ID: <375862.c2610713662@nixpkgs.nixlore.dev>
In-Reply-To: <375862@nixpkgs.nixlore.dev>
References: <375862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375862#issuecomment-2610713662
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah but swayfx is c++ with a different structure to sway's codebase which is c, there's not really a clear translation. I wrote a(n incorrect) patch for my own config just to get things building (though I don't care that it's incorrect since I don't use touchpads anyway).

***Incorrect (i.e. not valid to send to nixpkgs) patch follows:***
```diff
diff --git a/pkgs/by-name/sw/swayfx-unwrapped/libinput-bump.patch b/pkgs/by-name/sw/swayfx-unwrapped/libinput-bump.patch
new file mode 100644
index 000000000000..0a62337be2e5
--- /dev/null
+++ b/pkgs/by-name/sw/swayfx-unwrapped/libinput-bump.patch
@@ -0,0 +1,12 @@
+diff --git a/sway/ipc-json.c b/sway/ipc-json.c
+index d5866ef6..4eb58306 100644
+--- a/sway/ipc-json.c
++++ b/sway/ipc-json.c
+@@ -972,6 +972,7 @@ static json_object *describe_libinput_device(struct libinput_device *device) {
+ 
+ 		const char *drag_lock = "unknown";
+ 		switch (libinput_device_config_tap_get_drag_lock_enabled(device)) {
++		case LIBINPUT_CONFIG_DRAG_LOCK_ENABLED_STICKY:
+ 		case LIBINPUT_CONFIG_DRAG_LOCK_ENABLED:
+ 			drag_lock = "enabled";
+ 			break;
diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index f771a0101e24..199166dff7ea 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches =
     [
       ./load-configuration-from-etc.patch
+      ./libinput-bump.patch
 
       (substituteAll {
         src = ./fix-paths.patch;

```
