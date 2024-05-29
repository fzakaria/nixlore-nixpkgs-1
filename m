From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99?= =?utf-8?q?t_listed_in_settings?=
Date: Wed, 29 May 2024 02:38:18 +0000
Message-ID: <314969.c2136412109@nixpkgs.nixlore.dev>
In-Reply-To: <314969@nixpkgs.nixlore.dev>
References: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-2136412109
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working around #92265 and linking [`keybindings`](https://github.com/pop-os/shell/tree/aafc9458a47a68c396933c637de00421f5198a2a/keybindings) makes it work:

```nix
gnomeExtensions = pkgs.gnomeExtensions // {
  pop-shell = pkgs.gnomeExtensions.pop-shell.overrideAttrs (p: {
    postInstall = p.postInstall or "" + ''
      # Workaround for NixOS/nixpkgs#92265
      mkdir --parents "$out/share/gsettings-schemas/$name/glib-2.0"
      ln --symbolic "$out/share/gnome-shell/extensions/pop-shell@system76.com/schemas" "$out/share/gsettings-schemas/$name/glib-2.0/schemas"

      # Workaround for NixOS/nixpkgs#314969
      mkdir --parents "$out/share/gnome-control-center"
      ln --symbolic "$src/keybindings" "$out/share/gnome-control-center/keybindings"
    '';
  });
};
```

```nix
# Workaround for NixOS/nixpkgs#92265
services.xserver.desktopManager.gnome.sessionPath = [ pkgs.gnomeExtensions.pop-shell ];
```

> ![screenshot of Keyboard Shortcuts screen](https://github.com/NixOS/nixpkgs/assets/1844746/bc7e6040-880d-462b-9537-0995fddd4387)
