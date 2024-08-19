From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Mon, 19 Aug 2024 17:02:10 +0000
Message-ID: <335545.c2297030417@nixpkgs.nixlore.dev>
In-Reply-To: <335545@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#issuecomment-2297030417
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and ran the package. The app starts but doesn't detect my Streamdeck Neo

App logs are:

```
2024-08-19 12:58:53.335 | INFO     | __main__:quit_running:196 - Checking if another instance is running
2024-08-19 12:58:53.338 | INFO     | __main__:quit_running:204 - No other instance running, continuing
2024-08-19 12:58:53.338 | ERROR    | __main__:quit_running:205 - org.freedesktop.DBus.Error.ServiceUnknown: The name com.core447.StreamController was not provided by any .service files
2024-08-19 12:58:53.352 | ERROR    | src.backend.GnomeExtensions:connect_dbus:31 - Failed to connect to D-Bus: org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.Shell was not provided by any .service files
2024-08-19 12:58:53.562 | INFO     | src.backend.PageManagement.PageManagerBackend:update_auto_change_info:333 - Updated auto-change info in 0.0001251697540283203 seconds
2024-08-19 12:58:53.647 | INFO     | src.backend.PageManagement.PageManagerBackend:remove_old_backups:448 - Removed old page backups: 2024-08-15T07:34:31.103244
2024-08-19 12:58:53.975 | ERROR    | src.backend.WindowGrabber.WindowGrabber:init_integration:59 - Unsupported environment: kde with server: wayland for window grabber.
2024-08-19 12:58:53.976 | INFO     | autostart:setup_autostart_desktop_entry:81 - Setting up autostart using desktop entry
2024-08-19 12:58:53.976 | INFO     | autostart:setup_autostart_desktop_entry:92 - Autostart set up at: /home/ciferkey/.config/autostart/StreamController.desktop
2024-08-19 12:58:53.993 | INFO     | __main__:load:96 - Loading app
2024-08-19 12:58:54.019 | INFO     | src.backend.DeckManagement.DeckManager:__init__:70 - Beta resume mode: True

(process:111383): Gtk-WARNING **: 12:58:54.041: Theme parser error: style.css:399:19-27: Unknown name of pseudo-class

(process:111383): Gtk-WARNING **: 12:58:54.042: Unknown key gtk-modules in /home/ciferkey/.config/gtk-4.0/settings.ini

(process:111383): Adwaita-WARNING **: 12:58:54.238: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
2024-08-19 12:58:54.252 | INFO     | __main__:update_assets:164 - Updating 0 store assets took 0.27449560165405273 seconds
2024-08-19 12:58:54.281 | TRACE    | src.app:on_activate:73 - running: on_activate
2024-08-19 12:58:54.282 | TRACE    | src.windows.mainWindow.mainWindow:build:93 - Building main window
2024-08-19 12:58:54.559 | SUCCESS  | src.app:on_activate:103 - Finished loading app

(StreamController:111383): Gtk-WARNING **: 12:58:54.594: Allocating size to src+windows+mainWindow+mainWindow+MainWindow 0x337e5b30 without calling gtk_widget_measure(). How does the code know the size to allocate?
```

Whats the correct way to test a new module option from a PR? I imagine I would need to do that in order to have all the udev rules set up correctly. I have  flake based [config](https://github.com/ciferkey/NixOS-Config/blob/master/nixos/configuration.nix).
