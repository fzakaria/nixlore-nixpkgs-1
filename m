From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Sat, 12 Jul 2025 01:33:31 +0000
Message-ID: <397333.c3064474995@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3064474995
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So playing around with this a bit is seems that we can just hack out the installation of `/etc/mpv/encoding-profiles.conf` from the `meson.build` file and things work more or less correctly. I think this file is intended as a base (so it should probably live in `/usr` not `/etc`) but for most distros it is fine as this example/template gets installed and the user can edit it.

But since mpv doesn't support using the `/etc` file if present or falling back to `/usr` (aka the install prefix so `/nix/store/...` in our case) we basically need to chose between:
1. Include the default "`/usr` style".
2. Allow the edit to customize configs in `/etc`.

Given these two options it seems preferable to go with 2 since you can always install the default manually (and maybe we can make this file easy to acquire somehow to do that automatically in NixOS).

Additionally this file seems to be mostly (but not entirely) hacks for specific devices and was last updated 7 years ago. So I would wager a guess that it isn't that critical to most people's setups.

I just did this:

```patch
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4edc2c35c49e..db51cf2b3d68 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -128,16 +128,22 @@ stdenv.mkDerivation (finalAttrs: {
       mv mpv_identify mpv_identify.sh
       popd
     ''
+    # Don't install example config.
+    # This isn't really an example but more of a default and template, however mpv doesn't support falling back to a "/usr" type base when the user config isn't present. But overall it is better to
+    ''
+        sed -ie "/install_data('etc\/encoding-profiles.conf'/d" meson.build
+    ''
   ];
 
   # Ensure we reference 'lib' (not 'out') of Swift.
   # TODO: Remove this once the Swift wrapper doesn’t include these.
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
   '';
 
   mesonFlags = [
     (lib.mesonOption "default_library" "shared")
+    (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonBool "libmpv" true)
     (lib.mesonEnable "manpage-build" true)
     (lib.mesonEnable "cdda" cddaSupport)
```

The "fancy" alternative (other than convincing upstream) would be to patch mpv to support a fallback from `/etc/` to the package in the Nix store. But that is a relatively invasive patch which may be nice to avoid for such a small loss of functionality due to a missing default config.
