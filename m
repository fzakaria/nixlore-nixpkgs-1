From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk's headless mode.
Date: Tue, 20 May 2025 03:00:43 +0000
Message-ID: <323554.c2892766313@nixpkgs.nixlore.dev>
In-Reply-To: <323554@nixpkgs.nixlore.dev>
References: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554#issuecomment-2892766313
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me to run rustdesk without this KDE Plasma popup on first connection - which makes logged-in but headless impossible.

I'm not using service yet, so my setup is...

1 DP monitor connected to KVM
1 HDMI ghost dongle

When DP monitor is connected Dongle screen is not enabled, when DP is not connected Dongle screen is enabled.   RustDesk couldn't do this without this popup happening in KDE Plasma:

![Image](https://github.com/user-attachments/assets/5889aaf5-e7f4-439b-8266-8e119827abc9)

I had to emulate the KDE Remote Desktop [this patch](https://invent.kde.org/plasma/xdg-desktop-portal-kde/-/merge_requests/326/diffs#3a2b6aa1c58baa3f541d21488ad89d170272b079_29_40) and apply permissions... I'm not entirely sure all the permissions are required yet... I will verify as I do more systems, posting for the benefit others who might want to eventually code this into a NixOS option.

```python
#!/usr/bin/env python3
# nix-shell -p python313Packages.dbus-python
# ls ~/.local/share/flatpak/db
# Which of these is required? 

import dbus

bus = dbus.SessionBus()
permission_store = bus.get_object('org.freedesktop.impl.portal.PermissionStore', 
                                  '/org/freedesktop/impl/portal/PermissionStore')
interface = dbus.Interface(permission_store, 'org.freedesktop.impl.portal.PermissionStore')

# Create a dictionary with app permissions
app_permissions = {"rustdesk": ["yes"]}

# Create empty variant data
empty_data = dbus.Array([], signature="v")

# Set permission for "kde-authorized" table
interface.Set("kde-authorized", True, "remote-desktop", app_permissions, empty_data)

# Set permission for "screencast" table
interface.Set("screencast", True, "rustdesk", app_permissions, empty_data)

# Set permission for "remote-desktop" table
interface.Set("remote-desktop", True, "rustdesk", app_permissions, empty_data)

print("Permissions set successfully!")
```
