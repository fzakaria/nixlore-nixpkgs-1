From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Mon, 12 Jan 2026 19:32:34 +0000
Message-ID: <384689.c3740168998@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3740168998
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibus now gets quite unhappy and notifies on desktop session start with these set:

https://github.com/ibus/ibus/blob/0ed568768130920b28f3ae107ab3c99c1b9a231a/ui/gtk3/panel.vala#L1009-L1051

```
        if (m_is_wayland && !m_is_wayland_im && !is_gnome()) {
            var format =
                    _("IBus should be called from the desktop session in " +
                      "%s. For KDE, you can launch '%s' " +
                      "utility and go to \"Input & Output\" -> \"Keyboard\" " +
                      "-> \"Virtual Keyboard\" section and select " +
                      "\"%s\" icon and click \"Apply\" button to " +
                      "configure IBus in %s. For other desktop " +
                      "sessions, you can run \"%s\" command. " +
                      "Please refer each document about the \"Wayland " +
                      "input method\" configuration. Before you configure " +
                      "the \"Wayland input method\", you should make sure " +
                      "that QT_IM_MODULE and GTK_IM_MODULE environment " +
                      "variables are unset in the desktop session.");
                message = format.printf(
                        "Wayland",
                        "systemsettings",
                        "IBus Wayland",
                        "Wayland",
                        "ibus start");
        } else if (m_is_wayland && m_is_wayland_im && !is_gnome()) {
            var qt_im_module = Environment.get_variable("QT_IM_MODULE");
            var qt_im_modules = Environment.get_variable("QT_IM_MODULES");
            if ((qt_im_module != null && qt_im_module != "wayland") &&
                (qt_im_modules == null ||
                 !qt_im_modules.has_prefix("wayland"))) {
                var format =
                        _("Please unset QT_IM_MODULE and GTK_IM_MODULE " +
                          "environment variables and 'ibus-daemon --panel " +
                          "disable' should be executed as a child process " +
                          "of %s component.");
                message = format.printf(Environment.get_prgname());
            }
        }
```
