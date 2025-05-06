From: "ZhiZe-ZG" <ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powershell: PowerShell failed to inherit bash environment variables correctly, resulting in input method problems.
Date: Tue, 06 May 2025 14:08:18 +0000
Message-ID: <404647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404647
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I use powershell as my user default shell, this make joplin-desktop can not use the ibus-rime imput method. I'm sure this is a environment variable problem by test.

### Steps to reproduce

1. use powershell as user default shell:

```nix
  users.users.zhize = {
    isNormalUser = true;
    description = "zhize";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    # packages = with pkgs; [
    #  thunderbird
    # ];
    shell = pkgs.powershell;
  };
```

2. config ibus-rime input method:

```nix
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [
      rime
    ];
  };

```

3. install joplin-desktop by home manager
4. Launch joplin-desktop from powershell. The window of joplin-desktop can not access the rime input method but other windows (like firefox) are normal.
5. Launch joplin-desktop from bash and the rime works well.

I compared the environment variables of bash and powershell.

This is from bash:

```bash
ALACRITTY_LOG=/tmp/Alacritty-14483.log
ALACRITTY_SOCKET=/run/user/1000/Alacritty-wayland-0-14483.sock
ALACRITTY_WINDOW_ID=94244555835808
COLORTERM=truecolor
DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
DESKTOP_SESSION=gnome
DISPLAY=:0
DOTNET_CLI_TELEMETRY_OPTOUT=1
EDITOR=nano
__ETC_PROFILE_DONE=1
GDK_PIXBUF_MODULE_FILE=/nix/store/3dxyfvzic4q2cnd0zwl7qsfxmbkkcm1p-gdk-pixbuf-loaders.cache
GDM_LANG=en_US.UTF-8
GDMSESSION=gnome
GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/m6pw9zm25k2wgldxwqbi3jf1vg689gj4-xserver.conf -xkbdir /nix/store/mp9jnch5g0znk3wyiy0i595gwj780hm1-xkeyboard-config-2.44/etc/X11/xkb -logfile /dev/null -nolisten tcp
GIO_EXTRA_MODULES=/nix/store/7vhxci9anais9srhmlyjg3xxyxj3kfwz-gvfs-1.56.1/lib/gio/modules:/nix/store/7nm4x0dw8slb7vhhrswgw7wjr1k0wm6q-glib-networking-2.80.1/lib/gio/modules:/nix/store/k8rxlk2n0iqr2b7dqwn4rmi3h6bqb51g-dconf-0.40.0-lib/lib/gio/modules
GIO_LAUNCHED_DESKTOP_FILE=/etc/profiles/per-user/zhize/share/applications/Alacritty.desktop
GIO_LAUNCHED_DESKTOP_FILE_PID=14483
GI_TYPELIB_PATH=/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/girepository-1.0:/nix/store/rbhdvb09anyx1y1xrjid8flj8zsqbi8p-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/nz2zj25j35sij80prnajjjb874jhadk6-graphene-1.10.8/lib/girepository-1.0:/nix/store/ydai0rg3rznqczwqfz45ax3i95wk6f1z-harfbuzz-10.2.0/lib/girepository-1.0:/nix/store/nrlr79x6l23d4ihvqxy40mq7785x4bpr-pango-1.56.2/lib/girepository-1.0:/nix/store/b5qggi3ys4h56yrywd1p406ib5i96ygr-gsettings-desktop-schemas-47.1/lib/girepository-1.0:/nix/store/pgpzz8gwd0qqaq1fhzwv2af35wfwl03r-gtk4-4.16.12/lib/girepository-1.0:/nix/store/127834dv20mji8kb3cvbylwrki7gc1lj-librsvg-2.59.2/lib/girepository-1.0:/nix/store/yjcsb3s5zc09lkzcwgcy0gh2jyrkpiw9-gobject-introspection-wrapped-1.82.0/lib/girepository-1.0:/nix/store/pcqfa5yksk6bsvb1grl7bfshmn0dq83w-gobject-introspection-1.82.0/lib/girepository-1.0:/nix/store/23wd3l24xqhdaq355ia2p2ici3hcld8c-gcr-4.3.1/lib/girepository-1.0:/nix/store/nwsbf7xas92nkd503l5xbkfi64rmc9jg-accountsservice-23.13.9/lib/girepository-1.0:/nix/store/0rzvhzlbf47g8nvmrnajdixpw2ivzmnh-libsecret-0.21.7/lib/girepository-1.0:/nix/store/1fc3h73j7nxqvj62h5lkh9s3vsklrhd5-polkit-126/lib/girepository-1.0:/nix/store/7wzpjg2kiw2q6308gwzc2mqd3671gqn4-networkmanager-1.52.0/lib/girepository-1.0:/nix/store/d8dh89hx9h9y0dzvhz50n5glayyxazl8-libical-3.0.20/lib/girepository-1.0:/nix/store/4hi0jggwhv3zkyfabi3djwyhrwwn1lzb-libsoup-3.6.4/lib/girepository-1.0:/nix/store/kjsvii7g6bkbfkq9cv4j408hva63n60h-json-glib-1.10.6/lib/girepository-1.0:/nix/store/dbls0w3lr7pszyxgv2bjn1za0piqjmxf-evolution-data-server-3.54.3/lib/girepository-1.0:/nix/store/fxjglcvpcwsnzq96q3n0qfg9la77w3b6-libadwaita-1.6.4/lib/girepository-1.0:/nix/store/s00cqb8f2z4im9qhdbvwis7pccg6s0qq-gdm-47.0/lib/girepository-1.0:/nix/store/5dbscilx67al9xadfr3maxg7vq39xpbj-geoclue-2.7.2/lib/girepository-1.0:/nix/store/fr811g0xc1a3jq8y529pqw2hsr5kzawv-gnome-bluetooth-47.1/lib/girepository-1.0:/nix/store/vwgglm7zd2qfpkgi03k2pkkgm4brj9lp-at-spi2-core-2.54.1/lib/girepository-1.0:/nix/store/ygw3ikyxvrzfbz981gv8xmhsrgzigrh1-upower-1.90.6/lib/girepository-1.0:/nix/store/k8zjagj7qsffzkkkjsc649zl4dq03hl3-ibus-1.5.31/lib/girepository-1.0:/nix/store/gzk04wx02csl90vkx2j6cyfxrdphqqr7-gnome-desktop-44.1/lib/girepository-1.0:/nix/store/wixdqmlzj9avszqvv8jzn6igmp19kf71-gstreamer-1.26.0/lib/girepository-1.0:/nix/store/hs7frdjl1v9c7ag98vzy3lh03dghrzxa-gst-plugins-base-1.26.0/lib/girepository-1.0:/nix/store/vy1iygjam4fvrjafn7kwwcpdz1il80hs-libgweather-4.4.4/lib/girepository-1.0:/nix/store/j273zgj8avk59q4jn40wbnfjr2h80kmg-libnma-1.10.6/lib/girepository-1.0:/nix/store/vxfj94v78jyk5gkvib65mbingaf596wp-gnome-autoar-0.4.5/lib/girepository-1.0
GJS_DEBUG_OUTPUT=stderr
GJS_DEBUG_TOPICS=JS ERROR;JS LOG
GNOME_SETUP_DISPLAY=:1
GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/paky6a4ddwgcwg21nywwa92yf1ihxhkf-pipewire-1.4.1/lib/gstreamer-1.0:/nix/store/wixdqmlzj9avszqvv8jzn6igmp19kf71-gstreamer-1.26.0/lib/gstreamer-1.0:/nix/store/hs7frdjl1v9c7ag98vzy3lh03dghrzxa-gst-plugins-base-1.26.0/lib/gstreamer-1.0:/nix/store/1hfzaj4324yyf13ypq0bfid3g4dzzjrn-gst-plugins-good-1.26.0/lib/gstreamer-1.0
GTK_IM_MODULE=ibus
GTK_PATH=/home/zhize/.nix-profile/lib/gtk-2.0:/home/zhize/.nix-profile/lib/gtk-3.0:/home/zhize/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/zhize/.local/state/nix/profile/lib/gtk-2.0:/home/zhize/.local/state/nix/profile/lib/gtk-3.0:/home/zhize/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/zhize/lib/gtk-2.0:/etc/profiles/per-user/zhize/lib/gtk-3.0:/etc/profiles/per-user/zhize/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
HOME=/home/zhize
INFOPATH=/home/zhize/.nix-profile/info:/home/zhize/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/home/zhize/.local/state/nix/profile/info:/home/zhize/.local/state/nix/profile/share/info:/etc/profiles/per-user/zhize/info:/etc/profiles/per-user/zhize/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
INVOCATION_ID=b7614bbb2910402fb9ee70d0fe558319
JOURNAL_STREAM=9:7687
LANG=en_US.UTF-8
LC_ADDRESS=en_US.UTF-8
LC_IDENTIFICATION=en_US.UTF-8
LC_MEASUREMENT=en_US.UTF-8
LC_MONETARY=en_US.UTF-8
LC_NAME=en_US.UTF-8
LC_NUMERIC=en_US.UTF-8
LC_PAPER=en_US.UTF-8
LC_TELEPHONE=en_US.UTF-8
LC_TIME=en_US.UTF-8
LD_LIBRARY_PATH=/nix/store/kmq714baxkd5yzpnbp09b7dhnks6m74q-curl-8.12.1/lib:/nix/store/6pr4vfwd4s376sfa784d2ad0b82gdd2d-icu4c-76.1/lib:/nix/store/sdph6d44qv2gsw2305q4c2gd94h7l7m4-util-linux-minimal-2.40.4-lib/lib:/nix/store/2m9a38fm63jwx8kfrh5kidccbmqrzd7y-libunwind-1.8.1/lib:/nix/store/yss7dszbr0pz3zqym0kf167rh71l870m-openssl-3.4.1/lib:/nix/store/jnvgic75dlzjkrkgsmcq2awnhw3slr2r-lttng-ust-2.13.8/lib:/nix/store/fcy06jrlqxqpg5003jx8wbbwb5mwgd75-linux-pam-1.6.1/lib
LESSKEYIN_SYSTEM=/nix/store/agfb9wyplgppmwl71z9qjn3divdq1izb-lessconfig
LIBEXEC_PATH=/home/zhize/.nix-profile/libexec:/nix/profile/libexec:/home/zhize/.local/state/nix/profile/libexec:/etc/profiles/per-user/zhize/libexec:/nix/var/nix/profiles/default/libexec:/run/current-system/sw/libexec
LOCALE_ARCHIVE_2_27=/nix/store/akax5i01dv52g1afp4lw19if6av36pbx-glibc-locales-2.40-66/lib/locale/locale-archive
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
LOGNAME=zhize
LS_COLORS=rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.7z=01;31:*.ace=01;31:*.alz=01;31:*.apk=01;31:*.arc=01;31:*.arj=01;31:*.bz=01;31:*.bz2=01;31:*.cab=01;31:*.cpio=01;31:*.crate=01;31:*.deb=01;31:*.drpm=01;31:*.dwm=01;31:*.dz=01;31:*.ear=01;31:*.egg=01;31:*.esd=01;31:*.gz=01;31:*.jar=01;31:*.lha=01;31:*.lrz=01;31:*.lz=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.lzo=01;31:*.pyz=01;31:*.rar=01;31:*.rpm=01;31:*.rz=01;31:*.sar=01;31:*.swm=01;31:*.t7z=01;31:*.tar=01;31:*.taz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tgz=01;31:*.tlz=01;31:*.txz=01;31:*.tz=01;31:*.tzo=01;31:*.tzst=01;31:*.udeb=01;31:*.war=01;31:*.whl=01;31:*.wim=01;31:*.xz=01;31:*.z=01;31:*.zip=01;31:*.zoo=01;31:*.zst=01;31:*.avif=01;35:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:*~=00;90:*#=00;90:*.bak=00;90:*.crdownload=00;90:*.dpkg-dist=00;90:*.dpkg-new=00;90:*.dpkg-old=00;90:*.dpkg-tmp=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:*.swp=00;90:*.tmp=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:
MANAGERPID=1458
MEMORY_PRESSURE_WATCH=/sys/fs/cgroup/user.slice/user-1000.slice/user@1000.service/session.slice/org.gnome.Shell@wayland.service/memory.pressure
MEMORY_PRESSURE_WRITE=c29tZSAyMDAwMDAgMjAwMDAwMAA=
NIX_GSETTINGS_OVERRIDES_DIR=/nix/store/14v7qjna5hhn4il9aylg6rcd73xxbrdi-gnome-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
__NIXOS_SET_ENVIRONMENT_DONE=1
NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/zhize /home/zhize/.local/state/nix/profile /nix/profile /home/zhize/.nix-profile
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/zhize
NIX_XDG_DESKTOP_PORTAL_DIR=/run/current-system/sw/share/xdg-desktop-portal/portals
PAGER=less
PATH=/run/wrappers/bin:/home/zhize/.nix-profile/bin:/nix/profile/bin:/home/zhize/.local/state/nix/profile/bin:/etc/profiles/per-user/zhize/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
POWERSHELL_TELEMETRY_OPTOUT=1
PSModulePath=/home/zhize/.local/share/powershell/Modules:/usr/local/share/powershell/Modules:/nix/store/vqdhimm88v5k9cdnw5c61afac3gvv094-powershell-7.5.0/share/powershell/Modules
PWD=/home/zhize
QT_IM_MODULE=ibus
QTWEBKIT_PLUGIN_PATH=/home/zhize/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/home/zhize/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/zhize/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
_=/run/current-system/sw/bin/printenv
SESSION_MANAGER=local/TheThree:@/tmp/.ICE-unix/1568,unix/TheThree:/tmp/.ICE-unix/1568
SHELL=/run/current-system/sw/bin/pwsh
SHLVL=1
SPEECHD_CMD=/nix/store/qpawpfs5pz2gypzfazxp4qf2lgbiwkgq-speech-dispatcher-0.11.5/bin/speech-dispatcher
SSH_ASKPASS=/nix/store/4dx48xw1qfbjv6yyy0shmvvsf01xbx00-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass
SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
SYSTEMD_EXEC_PID=1594
TERMINFO_DIRS=/home/zhize/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/zhize/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/zhize/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
TERM=xterm
TZDIR=/etc/zoneinfo
USERNAME=zhize
USER=zhize
WAYLAND_DISPLAY=wayland-0
WINDOWID=94244555835808
XAUTHORITY=/run/user/1000/.mutter-Xwaylandauth.PO9S52
XCURSOR_PATH=/home/zhize/.icons:/home/zhize/.local/share/icons:/home/zhize/.nix-profile/share/icons:/home/zhize/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/zhize/.local/state/nix/profile/share/icons:/home/zhize/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/zhize/share/icons:/etc/profiles/per-user/zhize/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
XDG_CONFIG_DIRS=/etc/xdg:/home/zhize/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/zhize/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/zhize/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_CURRENT_DESKTOP=GNOME
XDG_DATA_DIRS=/nix/store/4g4d64x53zvizmc4pai48pv3a48na5vw-desktops/share:/home/zhize/.nix-profile/share:/nix/profile/share:/home/zhize/.local/state/nix/profile/share:/etc/profiles/per-user/zhize/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/rggycnvrr6whryvfkxgkp757m4psqv4w-gnome-shell-47.4/share/gsettings-schemas/gnome-shell-47.4
XDG_MENU_PREFIX=gnome-
XDG_RUNTIME_DIR=/run/user/1000
XDG_SESSION_CLASS=user
XDG_SESSION_DESKTOP=gnome
XDG_SESSION_TYPE=wayland
XMODIFIERS=@im=ibus
```

This is from powershell:

```powershell
ALACRITTY_LOG=/tmp/Alacritty-14483.log
ALACRITTY_SOCKET=/run/user/1000/Alacritty-wayland-0-14483.sock
ALACRITTY_WINDOW_ID=94244555835808
COLORTERM=truecolor
DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
DESKTOP_SESSION=gnome
DISPLAY=:0
DOTNET_CLI_TELEMETRY_OPTOUT=1
EDITOR=nvim
GDK_PIXBUF_MODULE_FILE=/nix/store/3dxyfvzic4q2cnd0zwl7qsfxmbkkcm1p-gdk-pixbuf-loaders.cache
GDM_LANG=en_US.UTF-8
GDMSESSION=gnome
GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/m6pw9zm25k2wgldxwqbi3jf1vg689gj4-xserver.conf -xkbdir /nix/store/mp9jnch5g0znk3wyiy0i595gwj780hm1-xkeyboard-config-2.44/etc/X11/xkb -logfile /dev/null -nolisten tcp
GIO_EXTRA_MODULES=/nix/store/7nm4x0dw8slb7vhhrswgw7wjr1k0wm6q-glib-networking-2.80.1/lib/gio/modules:/nix/store/k8rxlk2n0iqr2b7dqwn4rmi3h6bqb51g-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7nm4x0dw8slb7vhhrswgw7wjr1k0wm6q-glib-networking-2.80.1/lib/gio/modules:/nix/store/k8rxlk2n0iqr2b7dqwn4rmi3h6bqb51g-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7vhxci9anais9srhmlyjg3xxyxj3kfwz-gvfs-1.56.1/lib/gio/modules:/nix/store/7nm4x0dw8slb7vhhrswgw7wjr1k0wm6q-glib-networking-2.80.1/lib/gio/modules:/nix/store/k8rxlk2n0iqr2b7dqwn4rmi3h6bqb51g-dconf-0.40.0-lib/lib/gio/modules
GIO_LAUNCHED_DESKTOP_FILE=/etc/profiles/per-user/zhize/share/applications/Alacritty.desktop
GIO_LAUNCHED_DESKTOP_FILE_PID=14483
GI_TYPELIB_PATH=/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/girepository-1.0:/nix/store/rbhdvb09anyx1y1xrjid8flj8zsqbi8p-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/nz2zj25j35sij80prnajjjb874jhadk6-graphene-1.10.8/lib/girepository-1.0:/nix/store/ydai0rg3rznqczwqfz45ax3i95wk6f1z-harfbuzz-10.2.0/lib/girepository-1.0:/nix/store/nrlr79x6l23d4ihvqxy40mq7785x4bpr-pango-1.56.2/lib/girepository-1.0:/nix/store/b5qggi3ys4h56yrywd1p406ib5i96ygr-gsettings-desktop-schemas-47.1/lib/girepository-1.0:/nix/store/pgpzz8gwd0qqaq1fhzwv2af35wfwl03r-gtk4-4.16.12/lib/girepository-1.0:/nix/store/127834dv20mji8kb3cvbylwrki7gc1lj-librsvg-2.59.2/lib/girepository-1.0:/nix/store/yjcsb3s5zc09lkzcwgcy0gh2jyrkpiw9-gobject-introspection-wrapped-1.82.0/lib/girepository-1.0:/nix/store/pcqfa5yksk6bsvb1grl7bfshmn0dq83w-gobject-introspection-1.82.0/lib/girepository-1.0:/nix/store/23wd3l24xqhdaq355ia2p2ici3hcld8c-gcr-4.3.1/lib/girepository-1.0:/nix/store/nwsbf7xas92nkd503l5xbkfi64rmc9jg-accountsservice-23.13.9/lib/girepository-1.0:/nix/store/0rzvhzlbf47g8nvmrnajdixpw2ivzmnh-libsecret-0.21.7/lib/girepository-1.0:/nix/store/1fc3h73j7nxqvj62h5lkh9s3vsklrhd5-polkit-126/lib/girepository-1.0:/nix/store/7wzpjg2kiw2q6308gwzc2mqd3671gqn4-networkmanager-1.52.0/lib/girepository-1.0:/nix/store/d8dh89hx9h9y0dzvhz50n5glayyxazl8-libical-3.0.20/lib/girepository-1.0:/nix/store/4hi0jggwhv3zkyfabi3djwyhrwwn1lzb-libsoup-3.6.4/lib/girepository-1.0:/nix/store/kjsvii7g6bkbfkq9cv4j408hva63n60h-json-glib-1.10.6/lib/girepository-1.0:/nix/store/dbls0w3lr7pszyxgv2bjn1za0piqjmxf-evolution-data-server-3.54.3/lib/girepository-1.0:/nix/store/fxjglcvpcwsnzq96q3n0qfg9la77w3b6-libadwaita-1.6.4/lib/girepository-1.0:/nix/store/s00cqb8f2z4im9qhdbvwis7pccg6s0qq-gdm-47.0/lib/girepository-1.0:/nix/store/5dbscilx67al9xadfr3maxg7vq39xpbj-geoclue-2.7.2/lib/girepository-1.0:/nix/store/fr811g0xc1a3jq8y529pqw2hsr5kzawv-gnome-bluetooth-47.1/lib/girepository-1.0:/nix/store/vwgglm7zd2qfpkgi03k2pkkgm4brj9lp-at-spi2-core-2.54.1/lib/girepository-1.0:/nix/store/ygw3ikyxvrzfbz981gv8xmhsrgzigrh1-upower-1.90.6/lib/girepository-1.0:/nix/store/k8zjagj7qsffzkkkjsc649zl4dq03hl3-ibus-1.5.31/lib/girepository-1.0:/nix/store/gzk04wx02csl90vkx2j6cyfxrdphqqr7-gnome-desktop-44.1/lib/girepository-1.0:/nix/store/wixdqmlzj9avszqvv8jzn6igmp19kf71-gstreamer-1.26.0/lib/girepository-1.0:/nix/store/hs7frdjl1v9c7ag98vzy3lh03dghrzxa-gst-plugins-base-1.26.0/lib/girepository-1.0:/nix/store/vy1iygjam4fvrjafn7kwwcpdz1il80hs-libgweather-4.4.4/lib/girepository-1.0:/nix/store/j273zgj8avk59q4jn40wbnfjr2h80kmg-libnma-1.10.6/lib/girepository-1.0:/nix/store/vxfj94v78jyk5gkvib65mbingaf596wp-gnome-autoar-0.4.5/lib/girepository-1.0
GJS_DEBUG_OUTPUT=stderr
GJS_DEBUG_TOPICS=JS ERROR;JS LOG
GNOME_SETUP_DISPLAY=:1
GST_PLUGIN_SYSTEM_PATH_1_0=/nix/store/paky6a4ddwgcwg21nywwa92yf1ihxhkf-pipewire-1.4.1/lib/gstreamer-1.0:/nix/store/wixdqmlzj9avszqvv8jzn6igmp19kf71-gstreamer-1.26.0/lib/gstreamer-1.0:/nix/store/hs7frdjl1v9c7ag98vzy3lh03dghrzxa-gst-plugins-base-1.26.0/lib/gstreamer-1.0:/nix/store/1hfzaj4324yyf13ypq0bfid3g4dzzjrn-gst-plugins-good-1.26.0/lib/gstreamer-1.0
GTK_IM_MODULE=ibus
GTK_PATH=/home/zhize/.nix-profile/lib/gtk-2.0:/home/zhize/.nix-profile/lib/gtk-3.0:/home/zhize/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/zhize/.local/state/nix/profile/lib/gtk-2.0:/home/zhize/.local/state/nix/profile/lib/gtk-3.0:/home/zhize/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/zhize/lib/gtk-2.0:/etc/profiles/per-user/zhize/lib/gtk-3.0:/etc/profiles/per-user/zhize/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
HOME=/home/zhize
INFOPATH=/home/zhize/.nix-profile/info:/home/zhize/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/home/zhize/.local/state/nix/profile/info:/home/zhize/.local/state/nix/profile/share/info:/etc/profiles/per-user/zhize/info:/etc/profiles/per-user/zhize/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
INVOCATION_ID=b7614bbb2910402fb9ee70d0fe558319
JOURNAL_STREAM=9:7687
LANG=en_US.UTF-8
LC_ADDRESS=en_US.UTF-8
LC_IDENTIFICATION=en_US.UTF-8
LC_MEASUREMENT=en_US.UTF-8
LC_MONETARY=en_US.UTF-8
LC_NAME=en_US.UTF-8
LC_NUMERIC=en_US.UTF-8
LC_PAPER=en_US.UTF-8
LC_TELEPHONE=en_US.UTF-8
LC_TIME=en_US.UTF-8
LD_LIBRARY_PATH=/nix/store/kmq714baxkd5yzpnbp09b7dhnks6m74q-curl-8.12.1/lib:/nix/store/6pr4vfwd4s376sfa784d2ad0b82gdd2d-icu4c-76.1/lib:/nix/store/sdph6d44qv2gsw2305q4c2gd94h7l7m4-util-linux-minimal-2.40.4-lib/lib:/nix/store/2m9a38fm63jwx8kfrh5kidccbmqrzd7y-libunwind-1.8.1/lib:/nix/store/yss7dszbr0pz3zqym0kf167rh71l870m-openssl-3.4.1/lib:/nix/store/jnvgic75dlzjkrkgsmcq2awnhw3slr2r-lttng-ust-2.13.8/lib:/nix/store/fcy06jrlqxqpg5003jx8wbbwb5mwgd75-linux-pam-1.6.1/lib
LIBEXEC_PATH=/home/zhize/.nix-profile/libexec:/nix/profile/libexec:/home/zhize/.local/state/nix/profile/libexec:/etc/profiles/per-user/zhize/libexec:/nix/var/nix/profiles/default/libexec:/run/current-system/sw/libexec
LOCALE_ARCHIVE_2_27=/nix/store/akax5i01dv52g1afp4lw19if6av36pbx-glibc-locales-2.40-66/lib/locale/locale-archive
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
LOGNAME=zhize
MANAGERPID=1458
MEMORY_PRESSURE_WATCH=/sys/fs/cgroup/user.slice/user-1000.slice/user@1000.service/session.slice/org.gnome.Shell@wayland.service/memory.pressure
MEMORY_PRESSURE_WRITE=c29tZSAyMDAwMDAgMjAwMDAwMAA=
NIX_GSETTINGS_OVERRIDES_DIR=/nix/store/14v7qjna5hhn4il9aylg6rcd73xxbrdi-gnome-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
NIX_XDG_DESKTOP_PORTAL_DIR=/run/current-system/sw/share/xdg-desktop-portal/portals
PATH=/nix/store/vqdhimm88v5k9cdnw5c61afac3gvv094-powershell-7.5.0/share/powershell:/run/wrappers/bin:/home/zhize/.nix-profile/bin:/nix/profile/bin:/home/zhize/.local/state/nix/profile/bin:/etc/profiles/per-user/zhize/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
POWERSHELL_TELEMETRY_OPTOUT=1
PSModulePath=/home/zhize/.local/share/powershell/Modules:/usr/local/share/powershell/Modules:/nix/store/vqdhimm88v5k9cdnw5c61afac3gvv094-powershell-7.5.0/share/powershell/Modules
PWD=/home/zhize
QT_IM_MODULE=ibus
QTWEBKIT_PLUGIN_PATH=/home/zhize/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/home/zhize/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/zhize/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
SESSION_MANAGER=local/TheThree:@/tmp/.ICE-unix/1568,unix/TheThree:/tmp/.ICE-unix/1568
SHELL=/run/current-system/sw/bin/pwsh
SHLVL=0
SPEECHD_CMD=/nix/store/qpawpfs5pz2gypzfazxp4qf2lgbiwkgq-speech-dispatcher-0.11.5/bin/speech-dispatcher
SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
SYSTEMD_EXEC_PID=1594
TERMINFO_DIRS=/home/zhize/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/zhize/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/zhize/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
TERM=xterm
TZDIR=/etc/zoneinfo
USERNAME=zhize
USER=zhize
WAYLAND_DISPLAY=wayland-0
WINDOWID=94244555835808
XAUTHORITY=/run/user/1000/.mutter-Xwaylandauth.PO9S52
XCURSOR_PATH=/home/zhize/.icons:/home/zhize/.local/share/icons:/home/zhize/.nix-profile/share/icons:/home/zhize/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/zhize/.local/state/nix/profile/share/icons:/home/zhize/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/zhize/share/icons:/etc/profiles/per-user/zhize/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
XDG_CONFIG_DIRS=/etc/xdg:/home/zhize/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/zhize/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/zhize/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg:/nix/store/pz2l9m282mx9aqyskd1pjs3rh4sgyk93-gnome-settings-daemon-47.2/etc/xdg
XDG_CURRENT_DESKTOP=GNOME
XDG_DATA_DIRS=/nix/store/v5yj0cdlfihfq2vd09jlfywdk22qw00l-shared-mime-info-2.4/share:/nix/store/rggycnvrr6whryvfkxgkp757m4psqv4w-gnome-shell-47.4/share:/nix/store/b5qggi3ys4h56yrywd1p406ib5i96ygr-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1:/nix/store/pgpzz8gwd0qqaq1fhzwv2af35wfwl03r-gtk4-4.16.12/share/gsettings-schemas/gtk4-4.16.12:/nix/store/sp4fl506hg568a2jciz1a74y4f0nmw4z-gnome-keyring-46.2/share/gsettings-schemas/gnome-keyring-46.2:/nix/store/fpqsy1b1arwfz88c5npzrdlp61623615-mutter-47.5/share/gsettings-schemas/mutter-47.5:/nix/store/dbls0w3lr7pszyxgv2bjn1za0piqjmxf-evolution-data-server-3.54.3/share/gsettings-schemas/evolution-data-server-3.54.3:/nix/store/s00cqb8f2z4im9qhdbvwis7pccg6s0qq-gdm-47.0/share/gsettings-schemas/gdm-47.0:/nix/store/02bc9fabkajbl7zldkcqmdpv865qzkh5-gnome-clocks-47.0/share/gsettings-schemas/gnome-clocks-47.0:/nix/store/k8zjagj7qsffzkkkjsc649zl4dq03hl3-ibus-1.5.31/share/gsettings-schemas/ibus-1.5.31:/nix/store/pz2l9m282mx9aqyskd1pjs3rh4sgyk93-gnome-settings-daemon-47.2/share/gsettings-schemas/gnome-settings-daemon-47.2:/nix/store/paky6a4ddwgcwg21nywwa92yf1ihxhkf-pipewire-1.4.1/share/gsettings-schemas/pipewire-1.4.1:/nix/store/vy1iygjam4fvrjafn7kwwcpdz1il80hs-libgweather-4.4.4/share/gsettings-schemas/libgweather-4.4.4:/nix/store/j273zgj8avk59q4jn40wbnfjr2h80kmg-libnma-1.10.6/share/gsettings-schemas/libnma-1.10.6:/nix/store/rggycnvrr6whryvfkxgkp757m4psqv4w-gnome-shell-47.4/share/gsettings-schemas/gnome-shell-47.4:/nix/store/4g4d64x53zvizmc4pai48pv3a48na5vw-desktops/share:/home/zhize/.nix-profile/share:/nix/profile/share:/home/zhize/.local/state/nix/profile/share:/etc/profiles/per-user/zhize/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/yjhjp6k3csl6blvdk7hy0ggy32rxd2v4-gnome-session-47.0.1/share:/nix/store/b5qggi3ys4h56yrywd1p406ib5i96ygr-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1:/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49:/nix/store/pz2l9m282mx9aqyskd1pjs3rh4sgyk93-gnome-settings-daemon-47.2/share/gsettings-schemas/gnome-settings-daemon-47.2:/nix/store/yjhjp6k3csl6blvdk7hy0ggy32rxd2v4-gnome-session-47.0.1/share/gsettings-schemas/gnome-session-47.0.1:/nix/store/rggycnvrr6whryvfkxgkp757m4psqv4w-gnome-shell-47.4/share
XDG_MENU_PREFIX=gnome-
XDG_RUNTIME_DIR=/run/user/1000
XDG_SESSION_CLASS=user
XDG_SESSION_DESKTOP=gnome
XDG_SESSION_TYPE=wayland
XMODIFIERS=@im=ibus
```

The obvious problem is that the powershell environment varibales lack NIXPKGS_CONFIG, NIX_PROFILES and NIX_USER_PROFILE_DIR..

I run these command in powershell and the rime works well in joplin-desktop (even it was launched from powershell):

```powershell
$env:GTK_IM_MODULE="ibus"
$env:QT_IM_MODULE="ibus"
$env:XMODIFIERS="@im=ibus"




$env:GIO_EXTRA_MODULES="/nix/store/7vhxci9anais9srhmlyjg3xxyxj3kfwz-gvfs-1.56.1/lib/gio/modules:/nix/store/7nm4x0dw8slb7vhhrswgw7wjr1k0wm6q-glib-networking-2.80.1/lib/gio/modules:/nix/store/k8rxlk2n0iqr2b7dqwn4rmi3h6bqb51g-dconf-0.40.0-lib/lib/gio/modules"
$env:XDG_CONFIG_DIRS="/etc/xdg:/home/zhize/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/zhize/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/zhize/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg"
$env:XDG_DATA_DIRS="/nix/store/4g4d64x53zvizmc4pai48pv3a48na5vw-desktops/share:/home/zhize/.nix-profile/share:/nix/profile/share:/home/zhize/.local/state/nix/profile/share:/etc/profiles/per-user/zhize/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/rggycnvrr6whryvfkxgkp757m4psqv4w-gnome-shell-47.4/share/gsettings-schemas/gnome-shell-47.4"
$env:PATH="/run/wrappers/bin:/home/zhize/.nix-profile/bin:/nix/profile/bin:/home/zhize/.local/state/nix/profile/bin:/etc/profiles/per-user/zhize/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"


$env:NIXPKGS_CONFIG="/etc/nix/nixpkgs-config.nix"
$env:NIX_PROFILES="/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/zhize /home/zhize/.local/state/nix/profile /nix/profile /home/zhize/.nix-profile"
$env:NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/zhize"
```

It seems that this is because powershell does not inherit all the environment variables of bash correctly.


### Expected behaviour

powershell inherit all the bash environment variables correctly and th ibus-rime works well in joplin-desktop (even it is launched from powershell)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: error: unable to download 'https://channels.nixos.org/flake-registry.json': SSL connect error (35) TLS connect error: error:00000000:lib(0)::reason(0); retrying in 302 ms
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250423.507b630`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404647
