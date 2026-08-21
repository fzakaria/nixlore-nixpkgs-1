From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Fri, 21 Aug 2026 13:02:11 +0000
Message-ID: <303078.c5370121240@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5370121240
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the solution in https://github.com/NixOS/nixpkgs/pull/549241 seems to be a proper one, if we still want services.dbus.packages to include system.path, while also adding packages to it in modules.

I haven't looked closely, but I think that'll fix cases like the first one mentioned in https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-3064686826 (with `/nix/store/xz0r0ndpgivqi17gxcvmkz1a0yvryjl6-system-path/share/dbus-1/system-services/org.freedesktop.UPower.service` versus `/nix/store/50g7m9svx09bhllrfdgy1j4khwj2pn5b-upower-1.90.6/share/dbus-1/system-services/org.freedesktop.UPower.service`) but can't fix the second one (with `/etc/profiles/per-user/marienz/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service` versus `/run/current-system/sw/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service`).

(That first one looks like the scenario you describe that PR as fixing (one from `system.path`, the other from a module adding to `services.dbus.packages`). But the second one is user and system profile colliding, which doesn't seem fixable at build time...)

(The PR might still be a good idea just to cut down on noise, of course.)
