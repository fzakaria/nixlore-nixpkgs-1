From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Sat, 20 Jan 2024 23:54:29 +0000
Message-ID: <278941.c1902438457@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1902438457
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered that with Sublime Text, which appears to use theme name https://github.com/sublimehq/sublime_text/issues/5194#issuecomment-1020709999

I tried to reproduce the described algorithm but I am always just getting black color:

ST algorithm code
```nix
let
  pkgs = import ../nixpkgs {};

  testSrc = pkgs.writeText "test.c" ''
    #include <gtk/gtk.h>
    #include <gio/gio.h>

    char* get_gtk_theme_name() {
        GSettingsSchemaSource* gnome_source = g_settings_schema_source_get_default();
        g_autoptr(GSettingsSchema) gnome_schema = g_settings_schema_source_lookup(gnome_source, "org.gnome.desktop.interface", FALSE);

        if (gnome_schema == NULL) {
            return NULL;
        }

        g_autoptr(GSettings) gnome_settings = g_settings_new_full(gnome_schema, NULL, NULL);

        return g_settings_get_string(gnome_settings, "gtk-theme");
    }

    char* get_gtk_background_color(const char* theme_name, GdkRGBA* color) {
        g_autoptr(GtkStyleContext) style_context = gtk_style_context_new();
        g_autoptr(GtkCssProvider) css_provider = gtk_css_provider_get_named(theme_name, NULL); // also tried "light" and "dark" instead of NULL

        gtk_style_context_add_provider(style_context, GTK_STYLE_PROVIDER(css_provider), GTK_STYLE_PROVIDER_PRIORITY_USER);

        gtk_style_context_get_background_color(style_context, GTK_STATE_FLAG_SELECTED, color);
    }

    int main() {
        gtk_init(0, NULL);
        g_autofree char* theme_name = get_gtk_theme_name();
        printf("theme = %s\n", theme_name);
        GdkRGBA background_color = { 1.0, 1.0, 1.0, 1.0 };
        get_gtk_background_color(theme_name, &background_color);
        printf("rgb(%f, %f, %f)\n", background_color.red, background_color.green, background_color.blue);
        printf("dark = %d\n", background_color.red < 0.5 && background_color.green < 0.5 && background_color.blue < 0.5);

        return 0;
    }
  '';
in
pkgs.runCommandCC
  "gtk-theme-color"
  {
    nativeBuildInputs = with pkgs; [
      pkg-config
    ];

    buildInputs = with pkgs; [
      gtk3
      glib
      makeWrapper
    ];
  }
  ''
    mkdir -p "$out"

    cc -ggdb \
      $(pkg-config --cflags gtk+-3.0 gio-2.0) \
      $(pkg-config --libs gtk+-3.0 gio-2.0) \
      "${testSrc}" -o "$out/test"
  ''
```
