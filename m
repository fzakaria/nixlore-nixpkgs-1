From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Thu, 15 Jan 2026 23:02:29 +0000
Message-ID: <384689.r3668009751@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#pullrequestreview-3668009751
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do not like this but this is probably the only backportable ~~solution~~ something.

After this is merged, we can try removing the `GTK_IM_MODULE` completely in favour of [Fcitx wiki suggestions](https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland#GTK_IM_MODULE):

1. Adding RFC 42-style NixOS module for GTK Settings (`/etc/gtk-x.0/settings.ini`)
2. Setting `programs.gtkX.settings.gtk-im-module = "ibus";`
3. Setting 
    ```nix
    {
      programs.dconf.profiles.user.databases = [
        {
          settings."org/gnome/settings-daemon/plugins/xsettings" = {
            overrides = [
              (lib.gvariant.mkDictionaryEntry "Gtk/IMModule" (lib.gvariant.mkVariant "ibus"))
            ];
          };
        }
      ];
    }
    ```

    This is not mergeable but hopefully overriding it should be rare.

Then we would need to test it thoroughly with GTK 2, 3 and 4 apps on X desktop, in Wayland WM, in GNOME Shell and ran through XWayland.

Maybe there are some cursed non-GTK projects using the environment variable but they deserve to burn. Especially interested in how the settings interact (are they merged?) with `settings.ini` in home dir.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
