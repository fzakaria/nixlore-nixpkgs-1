From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Sat, 12 Jul 2025 05:02:49 +0000
Message-ID: <303078.c3064686826@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-3064686826
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on my system, I think most of these are there because dbus-broker is loading the same .service file twice through different paths/symlinks.

If I make the dbus-broker logging a little more verbose, including the path it loaded the conflicting service definition from:
```patch
diff --git a/src/launch/launcher.c b/src/launch/launcher.c
index 5985712..f189f4a 100644
--- a/src/launch/launcher.c
+++ b/src/launch/launcher.c
@@ -723,7 +723,7 @@ static int launcher_load_service_file(Launcher *launcher, const char *path, cons
                         log_append_service_path(&launcher->log, path);
                         log_append_service_name(&launcher->log, name);

-                        r = log_commitf(&launcher->log, "Ignoring duplicate name '%s' in service file '%s'\n", name, path);
+                        r = log_commitf(&launcher->log, "Ignoring duplicate name '%s' in service file '%s' (already seen in '%s')\n", name, path, old_service->data->path);
                         if (r)
                                 return error_fold(r);

```
it complains about paths like:
```
Jul 12 14:26:30 jian dbus-broker-launch[974]: Ignoring duplicate name 'org.freedesktop.UPower' in service file '/nix/store/50g7m9svx09bhllrfdgy1j4khwj2pn5b-upower-1.90.6/share/dbus-1/system-services/org.freedesktop.UPower.service' (already seen in '/nix/store/xz0r0ndpgivqi17gxcvmkz1a0yvryjl6-system-path/share/dbus-1/system-services/org.freedesktop.UPower.service')
```
Those are the same file by different names: the system-path one is a symlink to the upower one.

I *think* this happens because /etc/dbus-1/system.conf contains `<servicedir>` entries for both /nix/store/xz0r0ndpgivqi17gxcvmkz1a0yvryjl6-system-path/share/dbus-1/system-services and individual packages with symlinks to their .service files in system-path.

Similarly:
```
Jul 12 14:26:32 jian dbus-broker-launch[1565]: Ignoring duplicate name 'org.freedesktop.impl.portal.PermissionStore' in service file '/run/current-system/sw/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service' (already seen in '/etc/profiles/per-user/marienz/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service')
```
These are again the same file, but for this one I haven't tracked down why it's looking for service files in /etc/profiles/per-user/marienz/share/dbus-1/services.

For these paths, "Ignoring duplicate" is entirely cosmetic, but especially for that last one (where one entry is provided by NixOS while the other is from home-manager) I suspect hiding the duplicates from dbus-broker is not very practical... Might make more sense to have dbus-broker canonicalize the paths to the service files and not emit that warning (or at least downgrade it to an informational message) if it's skipping a file whose canonicalized path is the same as the already-loaded duplicate.

(That way you'd still get the warning if the .service files in /run/current-system and /etc/profiles/per-user/ are actually different: that seems like a case still worth warning about.)
