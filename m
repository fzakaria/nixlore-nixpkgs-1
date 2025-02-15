From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Sat, 15 Feb 2025 01:02:02 +0000
Message-ID: <381413.c2660592563@nixpkgs.nixlore.dev>
In-Reply-To: <381413@nixpkgs.nixlore.dev>
References: <381413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413#issuecomment-2660592563
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the first issue (without a reboot) by applying the following patch:
```diff
--- a/data/meson.build
+++ b/data/meson.build
@@ -1,10 +1,12 @@
 dataconf = configuration_data()
 dataconf.set('VERSION', meson.project_version())

+schemadir = get_option('prefix') / get_option('datadir') / 'glib-2.0' / 'schemas'
+settings_schemas = [ 'org.nemo.plugins.seahorse.gschema.xml', 'org.nemo.plugins.seahorse.window.gschema.xml' ]
+
 install_data(
-    'org.nemo.plugins.seahorse.gschema.xml',
-    'org.nemo.plugins.seahorse.window.gschema.xml',
+    settings_schemas,
     install_dir: get_option('datadir') / 'glib-2.0' / 'schemas',
 )
-
+meson.add_install_script('glib-compile-schemas', schemadir)
 install_man('nemo-seahorse-tool.1')

```

I was also able to fix these errors:
```
** (nemo-seahorse-tool:4362): WARNING **: 19:53:03.281: dbus call to list keys failed: The name org.gnome.seahorse was not provided by any .service files

** (nemo-seahorse-tool:4362): WARNING **: 19:53:03.284: dbus call to list keys failed: The name org.gnome.seahorse was not provided by any .service files
```
by adding this to the nixos config:
```nix
environment.systemPackages = [pkgs.libcryptui];
services.dbus.packages = [pkgs.libcryptui];
```
(Reason: the nemo plugin needs `seahorse-deamon` that is in `libcryptui` and not `seahorse` (`programs.seahorse.enable`)

I'll try to fix the other issues in the next days.
