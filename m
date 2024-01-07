From: "BobobUnicorn" <BobobUnicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: add libnotify; fix notifications
Date: Sun, 07 Jan 2024 19:47:01 +0000
Message-ID: <279306.c1880153503@nixpkgs.nixlore.dev>
In-Reply-To: <279306@nixpkgs.nixlore.dev>
References: <279306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279306#issuecomment-1880153503
X-GitHub-Login: BobobUnicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> notifications already work for me?

@NotAShelf Is it possible you have your LD_LIBRARY_PATH set to include libnotify elsewhere? There's a distinct difference for me here:
```
 △ ~ dbus-monitor "interface='org.freedesktop.Notifications'"
signal time=1704656381.870462 sender=org.freedesktop.DBus -> destination=:1.9362 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.9362"
signal time=1704656381.870473 sender=org.freedesktop.DBus -> destination=:1.9362 serial=4 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.9362"
^C
 △ ~ dbus-monitor "interface='org.freedesktop.Notifications'"                                                                                                                                                                              8s
signal time=1704656442.011300 sender=org.freedesktop.DBus -> destination=:1.9369 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.9369"
signal time=1704656442.011317 sender=org.freedesktop.DBus -> destination=:1.9369 serial=4 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.9369"
method call time=1704656448.537716 sender=:1.9364 -> destination=:1.8520 serial=14 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=GetServerInformation
method call time=1704656448.537981 sender=:1.9364 -> destination=:1.8520 serial=15 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=GetCapabilities
method call time=1704656448.539934 sender=:1.9364 -> destination=:1.8520 serial=16 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=Notify
   string "WebCord"
   uint32 1403
   string ""
   string "Discord"
   string "Swoosh. Notifications are a go!"
   array [
      string "default"
      string "View"
   ]
```

The first part of this is prior to the change; the second is after the change.

> I suppose you are referring to this check: https://github.com/electron/electron/blob/v28.0.0/shell/browser/notifications/linux/libnotify_notification.cc#L60
> 
> But even with wrapping this additional lib, and all permissions enabled in settings, I'm not able to get desktop notifications from webcord (while I do get them from other electron apps like signal).
> 
> fwiw, I also can't get notifs working on Arch with either of their AUR webcord packages, nor even the official appimage

@eclairevoyant Would there be something else in your setup that's causing the issue? The main salient pieces I've been able to put together is that it depends on libnotify, and that a notification server must be running. Outside of that, I've not seen if this works OOTB in other DEs (I use sway, with dunst as my notification server).
