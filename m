From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.pygobject3: propagate gobject-introspection setup hook and glib
Date: Thu, 02 May 2024 10:18:48 +0000
Message-ID: <308488.patch.6e9e56e11437@nixpkgs.nixlore.dev>
In-Reply-To: <308488@nixpkgs.nixlore.dev>
References: <308488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308488/commits/6e9e56e11437f5008cfc1e681a52fd6fc1547793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if a package just depended on GLib (or other bindings shipped with gobject-introspection), wrapper was not needed since `${gobject-introspection}/lib/girepository-1.0` is implicitly on typelib path. Now that GLib bindings were moved to `glib` package, `${glib}/lib/girepository-1.0` must be added to `GI_TYPELIB_PATH` by the wrapper (or `gobject-introspection` setup hook for build time).

This broke packages like `power-profile-daemon` at runtime and `python3.pkgs.pydbus` at build time.

While we cannot sensibly propagate wrapping, we can at least fix the build time issues by propagating `glib` and the g-i setup hook.

---

I believe it should be possible to use `pygobject3` without `GLib` bindings in theory, so propagating `glib` is not exactly correct. But since all practical projects will probably need `GLib` or `GObject` anyway, it might still be a a good idea to propagate `glib` from `pygobject3`.

We probably want to propagate `gobject-introspection.setupHook` from `pygobject3` all the time because without the environment variables set by the setup hook, no bindings will be available.

I do not think we do not want to propagate `gobject-introspection` since it now just contains typelibs for bunch of third-party libraries (e.g. cairo, fontconfig, xrandr…) which are not needed most of the time, the old libgirepository (which is usually only linked against) and build tools (needed for producing bindings, not for consuming them).

---

If `pygobject3` goes to `buildInputs` (`(0,1)`), `gobject-introspection.setupHook` should go to `depsBuildBuildPropagated` (`(-1,-1)`) in `pygobject3` to result in `(-1,0)` (`nativeBuildInputs`) in dependents, and `glib` should go to `depsHostHostPropagated` (`(0,0)`), if we want it in `(0,1)` (`buildInputs`). We cannot propagate `setupHook` attribute directly, since it is not a package, though.
---
 pkgs/development/python-modules/pygobject/3.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index c80d7a6dda56..2b6c1438f213 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -11,6 +11,7 @@
 , meson
 , ninja
 , pythonOlder
+, runCommandLocal
 , gnome
 , python
 }:
@@ -48,6 +49,15 @@ buildPythonPackage rec {
     ncurses
   ];
 
+  depsBuildBuildPropagated = [
+    glib # TODO: Not sure why it works here, when the proper place is depsHostHostPropagated IMO.
+    gobject-introspection.setupHook
+  ];
+
+  depsHostHostPropagated = [
+    glib
+  ];
+
   propagatedBuildInputs = [
     pycairo
   ];
