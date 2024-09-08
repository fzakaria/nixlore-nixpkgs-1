From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 07:04:16 +0000
Message-ID: <276662.rc1749110622@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749094522@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749094522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749110622
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteInPlace blivetgui/gui_utils.py --replace /usr/share $out/share
> +    substituteInPlace blivet-gui --replace "pkexec blivet-gui-daemon" "pkexec $out/bin/blivet-gui-daemon"
> +    substituteInPlace blivet-gui --replace "pkexec" "${pkexecPath}"
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : ${adwaita-icon-theme}/share)
> +  '';

Unfortunately this still seems to be required, at least on non-NixOS. Without it, startup fails with:
```
(.blivet-gui-wrapped:35127): Gtk-WARNING **: 06:51:22.911: Could not find the icon 'edit-select-all-symbolic'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
Traceback (most recent call last):
  File "/nix/store/nzg1qlydl5b4392i4n5cvppf0dpw18fk-blivet-gui-2.5.0/bin/..blivet-gui-wrapped-wrapped", line 121, in <module>
    main()
  File "/nix/store/nzg1qlydl5b4392i4n5cvppf0dpw18fk-blivet-gui-2.5.0/bin/..blivet-gui-wrapped-wrapped", line 115, in main
    BlivetGUI(client, exclusive_disks=options.disks, keep_above=options.keep_above, auto_dev_updates=options.auto_dev_updates)
  File "/nix/store/nzg1qlydl5b4392i4n5cvppf0dpw18fk-blivet-gui-2.5.0/lib/python3.12/site-packages/blivetgui/blivetgui.py", line 151, in __init__
    self.list_actions = ListActions(self)
                        ^^^^^^^^^^^^^^^^^
  File "/nix/store/nzg1qlydl5b4392i4n5cvppf0dpw18fk-blivet-gui-2.5.0/lib/python3.12/site-packages/blivetgui/list_actions.py", line 53, in __init__
    icon_edit = Gtk.IconTheme.load_icon(icon_theme, "edit-select-all-symbolic", 16, 0)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: gtk-icon-theme-error-quark: Icon 'edit-select-all-symbolic' not present in theme Adwaita (0)

(.blivet-gui-wrapped:35127): Gtk-CRITICAL **: 06:51:30.069: gtk_main_quit: assertion 'main_loops != NULL' failed
```
