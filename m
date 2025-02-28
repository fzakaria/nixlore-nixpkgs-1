From: "LukeCarrier" <LukeCarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: pass user fonts and icons
Date: Fri, 28 Feb 2025 23:19:04 +0000
Message-ID: <355523.c2691705366@nixpkgs.nixlore.dev>
In-Reply-To: <355523@nixpkgs.nixlore.dev>
References: <355523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355523#issuecomment-2691705366
X-GitHub-Login: LukeCarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, I don't have the time to endlessly rebase this PR or deal with hostility.

The context I should probably have led with, though, is that with the following HM configuration:

```nix
gtk = {
  enable = true;
  cursorTheme = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 32;
  };
};

home.pointerCursor = {
  package = pkgs.bibata-cursors;
  name = "Bibata-Modern-Classic";
  size = 32;
};

wayland.windowManager.hyprland.env = [
  "HYPRCURSOR_THEME,Bibata-Modern-Classic"
  "HYPRCURSOR_SIZE,32"
  "XCURSOR_THEME,Bibata-Modern-Classic"
  "XCURSOR_SIZE,32"
];
```

Links do get created in the FHS directories:

```console
❯ ls -hal ~/.icons
total 20K
drwxr-xr-x  4 lukecarrier users 4.0K Mar  1 00:28 ./
drwx------ 57 lukecarrier users 4.0K Mar  1 00:28 ../
lrwxrwxrwx  1 lukecarrier users   91 Mar  1 00:28 Bibata-Modern-Classic -> /nix/store/qkrvj3h4xy5z4b7vmsk3i0mdxzig1i65-home-manager-files/.icons/Bibata-Modern-Classic/
drwxr-xr-x  2 lukecarrier users 4.0K Mar  1 00:28 default/
drwx------  8 lukecarrier users 4.0K Dec  5 19:44 hicolor/

❯ ls -hal ~/.local/share/icons
total 24K
drwxr-xr-x  5 lukecarrier users 4.0K Mar  1 00:28 ./
drwx------ 56 lukecarrier users 4.0K Feb 28 18:16 ../
lrwxrwxrwx  1 lukecarrier users  103 Mar  1 00:28 Bibata-Modern-Classic -> /nix/store/qkrvj3h4xy5z4b7vmsk3i0mdxzig1i65-home-manager-files/.local/share/icons/Bibata-Modern-Classic/
drwxr-xr-x  2 lukecarrier users 4.0K Mar  1 00:28 default/
drwxr-xr-x  2 lukecarrier users 4.0K Feb  1 19:39 distrobox/
drwxr-xr-x 12 lukecarrier users 4.0K Dec  5 19:44 hicolor/
```

Cursors work correctly in applications run outside of the bubblewrap sandbox, but inside of it these links point at inaccessible nix store paths, which we need to add read only mounts for:

```console
❯ flatpak run --command=sh org.mozilla.Thunderbird
[📦 org.mozilla.Thunderbird ~]$ ls -hal /run/host/user-share/icons/Bibata-Modern-Classic
lrwxrwxrwx 1 lukecarrier users 103 Mar  1 00:28 /run/host/user-share/icons/Bibata-Modern-Classic -> /nix/store/qkrvj3h4xy5z4b7vmsk3i0mdxzig1i65-home-manager-files/.local/share/icons/Bibata-Modern-Classic
[📦 org.mozilla.Thunderbird ~]$ ls -hal /nix/store/qkrvj3h4xy5z4b7vmsk3i0mdxzig1i65-home-manager-files/.local/share/icons/Bibata-Modern-Classic
ls: cannot access '/nix/store/qkrvj3h4xy5z4b7vmsk3i0mdxzig1i65-home-manager-files/.local/share/icons/Bibata-Modern-Classic': No such file or directory
```
