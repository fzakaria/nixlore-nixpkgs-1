From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenmonitor: source 404s
Date: Sun, 01 Sep 2024 16:58:07 +0000
Message-ID: <338641.c2323424980@nixpkgs.nixlore.dev>
In-Reply-To: <338641@nixpkgs.nixlore.dev>
References: <338641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338641#issuecomment-2323424980
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aur package https://aur.archlinux.org/packages/zenmonitor3-git
Uses https://git.exozy.me/a/zenmonitor3 which was last commited to 2023

This is the cached zenmonitor3 source `/nix/store/hmlcbv9pj6n9ghgy6xgsnhjwah9jdsz7-source`

`diffoscope --exclude-directory-metadata=yes zenmonitor3-old-src zenmonitor3`
```
--- zenmonitor3-old-src
+++ zenmonitor3
├── file list
│ @@ -1,6 +1,7 @@
│ +.git
│  LICENSE
│  README.md
│  data
│  makefile
│  screenshot.png
│  src
│   --- zenmonitor3-old-src/README.md
├── +++ zenmonitor3/README.md
│ @@ -62,7 +62,10 @@
│  make
│  sudo make install
│  sudo make install-polkit
│  ```
│
│  ## Setup on Arch
│  You may use the AUR package [zenmonitor3-git](https://aur.archlinux.org/packages/zenmonitor3-git/) to install via [traditional method](https://wiki.archlinux.org/index.php/Arch_User_Repository) or using an AUR helper.
│ +
│ +## Installation for Fedora 35+
│ +You can install it from the [copr package repo](https://copr.fedorainfracloud.org/coprs/birkch/zenpower3/)
│   --- zenmonitor3-old-src/data
├── +++ zenmonitor3/data
│ │   --- zenmonitor3-old-src/data/zenmonitor-root.desktop.in
│ ├── +++ zenmonitor3/data/zenmonitor-root.desktop.in
│ │ @@ -1,8 +1,9 @@
│ │  [Desktop Entry]
│ │  Name=Zenmonitor (root)
│ │  Comment=Monitoring software for AMD Zen-based CPUs
│ │  Exec=pkexec @APP_EXEC@
│ │ +Icon=utilities-system-monitor
│ │  Type=Application
│ │  Categories=GTK;System;
│ │  Terminal=false
│ │  Keywords=CPU;AMD;zen;system;core;speed;clock;temperature;voltage;
│ │   --- zenmonitor3-old-src/data/zenmonitor.desktop.in
│ ├── +++ zenmonitor3/data/zenmonitor.desktop.in
│ │ @@ -1,8 +1,9 @@
│ │  [Desktop Entry]
│ │  Name=Zenmonitor
│ │  Comment=Monitoring software for AMD Zen-based CPUs
│ │  Exec=@APP_EXEC@
│ │ +Icon=utilities-system-monitor
│ │  Type=Application
│ │  Categories=GTK;System;
│ │  Terminal=false
│ │  Keywords=CPU;AMD;zen;system;core;speed;clock;temperature;voltage;
│   --- zenmonitor3-old-src/makefile
├── +++ zenmonitor3/makefile
│ @@ -25,28 +25,28 @@
│  	$(CC) -Isrc/include `pkg-config --cflags glib-2.0` $(BUILD_FILES_CLI) -o zenmonitor-cli `pkg-config --libs glib-2.0` -lm -lncurses -no-pie -Wall $(CFLAGS)
│
│  install:
│  	mkdir -p $(DESTDIR)$(PREFIX)/bin
│  	install -m 755 zenmonitor $(DESTDIR)$(PREFIX)/bin
│
│  	mkdir -p $(DESTDIR)$(PREFIX)/share/applications
│ -	sed -e "s|@APP_EXEC@|${DESTDIR}${PREFIX}/bin/zenmonitor|" \
│ +	sed -e "s|@APP_EXEC@|${PREFIX}/bin/zenmonitor|" \
│  			data/zenmonitor.desktop.in > \
│  			$(DESTDIR)$(PREFIX)/share/applications/zenmonitor.desktop
│
│  install-cli:
│  	mkdir -p $(DESTDIR)$(PREFIX)/bin
│  	install -m 755 zenmonitor-cli $(DESTDIR)$(PREFIX)/bin
│
│  install-polkit:
│ -	sed -e "s|@APP_EXEC@|${DESTDIR}${PREFIX}/bin/zenmonitor|" \
│ +	sed -e "s|@APP_EXEC@|${PREFIX}/bin/zenmonitor|" \
│  			data/zenmonitor-root.desktop.in > \
│  			$(DESTDIR)$(PREFIX)/share/applications/zenmonitor-root.desktop
│
│ -	sed -e "s|@APP_EXEC@|${DESTDIR}${PREFIX}/bin/zenmonitor|" \
│ +	sed -e "s|@APP_EXEC@|${PREFIX}/bin/zenmonitor|" \
│  			data/org.pkexec.zenmonitor.policy.in > \
│  			$(DESTDIR)/usr/share/polkit-1/actions/org.pkexec.zenmonitor.policy
│
│  uninstall:
│  	rm -f $(DESTDIR)$(PREFIX)/bin/zenmonitor
│  	rm -f $(DESTDIR)$(PREFIX)/share/applications/zenmonitor.desktop
│  	rm -f $(DESTDIR)$(PREFIX)/share/applications/zenmonitor-root.desktop
│   --- zenmonitor3-old-src/src
├── +++ zenmonitor3/src
│ │   --- zenmonitor3-old-src/src/gui.c
│ ├── +++ zenmonitor3/src/gui.c
│ │ @@ -140,15 +140,15 @@
│ │                                                       NULL);
│ │      g_object_set(renderer, "family", "monotype", NULL);
│ │      gtk_tree_view_append_column (treeview, column);
│ │  }
│ │
│ │  static void about_btn_clicked(GtkButton *button, gpointer user_data) {
│ │      GtkWidget *dialog;
│ │ +    const gchar *website = "https://git.exozy.me/a/zenmonitor3";
│ │ -    const gchar *website = "https://github.com/Ta180m/zenmonitor3";
│ │      const gchar *msg = "**Zenmonitor3** %s\n"
│ │                         "Zenmonitor3 is monitoring software for AMD Zen-based CPUs, now with Zen 3 support!\n"
│ │                         "<a href=\"%s\">%s</a>\n\n"
│ │                         "Created by: Ondrej Čerman\n"
│ │                         "Fork by: Anthony Wang";
│ │
│ │      dialog = gtk_message_dialog_new_with_markup(GTK_WINDOW (window),
```
