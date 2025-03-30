From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] treewide: add autoPatchPcHook to appropriate packages
Date: Sun, 30 Mar 2025 13:18:54 +0000
Message-ID: <394607.patch.4773e21eb3e5@nixpkgs.nixlore.dev>
In-Reply-To: <394607@nixpkgs.nixlore.dev>
References: <394607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394607/commits/4773e21eb3e547cd2063e40e9c5e96a55de04141
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ImageMagick/default.nix  |  2 ++
 pkgs/applications/graphics/gimp/default.nix         |  2 ++
 pkgs/applications/graphics/tesseract/tesseract3.nix |  2 ++
 pkgs/applications/graphics/tesseract/tesseract4.nix |  2 ++
 pkgs/applications/graphics/tesseract/tesseract5.nix |  2 ++
 pkgs/applications/video/mpv/default.nix             |  2 ++
 pkgs/by-name/ac/accountsservice/package.nix         |  2 ++
 pkgs/by-name/al/alsa-lib/package.nix                |  3 +++
 pkgs/by-name/ap/aprutil/package.nix                 |  2 ++
 pkgs/by-name/at/at-spi2-core/package.nix            |  2 ++
 pkgs/by-name/ay/ayatana-ido/package.nix             |  2 ++
 pkgs/by-name/ba/babl/package.nix                    |  2 ++
 pkgs/by-name/br/brotli/package.nix                  |  6 +++++-
 pkgs/by-name/ca/cairo/package.nix                   |  2 ++
 pkgs/by-name/co/colord/package.nix                  |  2 ++
 pkgs/by-name/cr/cryptsetup/package.nix              |  6 +++++-
 pkgs/by-name/cu/curlMinimal/package.nix             | 13 +++++++++----
 pkgs/by-name/db/dbus-glib/package.nix               |  2 ++
 pkgs/by-name/db/dbus_cplusplus/package.nix          |  6 +++++-
 pkgs/by-name/dc/dconf/package.nix                   |  2 ++
 pkgs/by-name/eg/egl-wayland/package.nix             |  2 ++
 pkgs/by-name/el/elfutils/package.nix                |  2 ++
 pkgs/by-name/ex/exiv2/package.nix                   |  2 ++
 pkgs/by-name/fc/fcft/package.nix                    |  2 ++
 pkgs/by-name/fl/flac/package.nix                    |  2 ++
 pkgs/by-name/fl/flatpak/package.nix                 |  2 ++
 pkgs/by-name/fl/fluidsynth/package.nix              |  2 ++
 pkgs/by-name/fr/freetype/package.nix                |  2 ++
 pkgs/by-name/gd/gd/package.nix                      |  2 ++
 pkgs/by-name/ge/geoclue2/package.nix                |  2 ++
 pkgs/by-name/ge/geocode-glib/package.nix            |  2 ++
 pkgs/by-name/ge/gexiv2/package.nix                  |  2 ++
 pkgs/by-name/gl/glib-testing/package.nix            |  2 ++
 pkgs/by-name/gl/glib/package.nix                    |  2 ++
 pkgs/by-name/gn/gnome-autoar/package.nix            |  2 ++
 pkgs/by-name/gn/gnome-desktop/package.nix           |  2 ++
 pkgs/by-name/gr/graphene/package.nix                |  2 ++
 pkgs/by-name/gs/gspell/package.nix                  |  2 ++
 pkgs/by-name/gt/gtk-layer-shell/package.nix         |  2 ++
 pkgs/by-name/gt/gts/package.nix                     |  2 ++
 pkgs/by-name/gu/gupnp-av/package.nix                |  2 ++
 pkgs/by-name/gu/gupnp-dlna/package.nix              |  2 ++
 pkgs/by-name/gu/gupnp-igd/package.nix               |  2 ++
 pkgs/by-name/gu/gusb/package.nix                    |  2 ++
 pkgs/by-name/in/inih/package.nix                    |  2 ++
 pkgs/by-name/ja/jasper/package.nix                  |  2 ++
 pkgs/by-name/js/json-glib/package.nix               |  2 ++
 pkgs/by-name/la/lapack-reference/package.nix        |  2 ++
 pkgs/by-name/ld/ldb/package.nix                     |  2 ++
 pkgs/by-name/le/lensfun/package.nix                 |  2 ++
 pkgs/by-name/li/libabw/package.nix                  |  2 ++
 pkgs/by-name/li/libaom/package.nix                  |  2 ++
 pkgs/by-name/li/libappindicator/package.nix         |  2 ++
 pkgs/by-name/li/libarchive/package.nix              |  2 ++
 pkgs/by-name/li/libass/package.nix                  |  2 ++
 pkgs/by-name/li/libassuan/package.nix               |  3 +++
 pkgs/by-name/li/libavc1394/package.nix              |  6 +++++-
 pkgs/by-name/li/libavif/package.nix                 |  2 ++
 pkgs/by-name/li/libayatana-appindicator/package.nix |  2 ++
 pkgs/by-name/li/libayatana-indicator/package.nix    |  2 ++
 pkgs/by-name/li/libblockdev/package.nix             |  2 ++
 pkgs/by-name/li/libbsd/package.nix                  |  6 +++++-
 pkgs/by-name/li/libcamera/package.nix               |  2 ++
 pkgs/by-name/li/libcmis/package.nix                 |  2 ++
 pkgs/by-name/li/libdbusmenu/package.nix             |  2 ++
 pkgs/by-name/li/libde265/package.nix                |  2 ++
 pkgs/by-name/li/libdecor/package.nix                |  2 ++
 pkgs/by-name/li/libdrm/package.nix                  |  2 ++
 pkgs/by-name/li/libe-book/package.nix               |  6 +++++-
 pkgs/by-name/li/libei/package.nix                   |  2 ++
 pkgs/by-name/li/libepubgen/package.nix              |  2 ++
 pkgs/by-name/li/libetonyek/package.nix              |  2 ++
 pkgs/by-name/li/libevent/package.nix                |  2 ++
 pkgs/by-name/li/libfido2/package.nix                |  2 ++
 pkgs/by-name/li/libgcrypt/package.nix               |  5 ++++-
 pkgs/by-name/li/libgdata/package.nix                |  2 ++
 pkgs/by-name/li/libgnomekbd/package.nix             |  2 ++
 pkgs/by-name/li/libgphoto2/package.nix              |  2 ++
 pkgs/by-name/li/libgsf/package.nix                  |  2 ++
 pkgs/by-name/li/libgudev/package.nix                |  2 ++
 pkgs/by-name/li/libgweather/package.nix             |  2 ++
 pkgs/by-name/li/libgxps/package.nix                 |  2 ++
 pkgs/by-name/li/libheif/package.nix                 |  2 ++
 pkgs/by-name/li/libical/package.nix                 |  2 ++
 pkgs/by-name/li/libiec61850/package.nix             |  6 +++++-
 pkgs/by-name/li/libimobiledevice-glue/package.nix   |  2 ++
 pkgs/by-name/li/libindicator/package.nix            |  2 ++
 pkgs/by-name/li/libinsane/package.nix               |  2 ++
 pkgs/by-name/li/libjxl/package.nix                  |  2 ++
 pkgs/by-name/li/libksba/package.nix                 |  2 ++
 pkgs/by-name/li/liblangtag/package.nix              |  2 ++
 pkgs/by-name/li/libmbim/package.nix                 |  2 ++
 pkgs/by-name/li/libmtp/package.nix                  |  2 ++
 pkgs/by-name/li/libmwaw/package.nix                 |  6 +++++-
 pkgs/by-name/li/libmypaint/package.nix              |  2 ++
 pkgs/by-name/li/libnetfilter_conntrack/package.nix  |  6 +++++-
 pkgs/by-name/li/libnetfilter_log/package.nix        |  6 +++++-
 pkgs/by-name/li/libnftnl/package.nix                |  6 +++++-
 pkgs/by-name/li/libnice/package.nix                 |  2 ++
 pkgs/by-name/li/libnl/package.nix                   |  2 ++
 pkgs/by-name/li/libnotify/package.nix               |  2 ++
 pkgs/by-name/li/libnvme/package.nix                 |  2 ++
 pkgs/by-name/li/libodfgen/package.nix               |  6 +++++-
 pkgs/by-name/li/libopenmpt/package.nix              |  2 ++
 pkgs/by-name/li/libosinfo/package.nix               |  2 ++
 pkgs/by-name/li/libpcap/package.nix                 |  2 ++
 pkgs/by-name/li/libpff/package.nix                  |  2 ++
 pkgs/by-name/li/libplacebo/package.nix              |  2 ++
 pkgs/by-name/li/libplist/package.nix                |  2 ++
 pkgs/by-name/li/libportal/package.nix               |  2 ++
 pkgs/by-name/li/libproxy/package.nix                |  2 ++
 pkgs/by-name/li/libqmi/package.nix                  |  2 ++
 pkgs/by-name/li/libqrtr-glib/package.nix            |  2 ++
 pkgs/by-name/li/libraqm/package.nix                 |  2 ++
 pkgs/by-name/li/libraw/package.nix                  |  2 ++
 pkgs/by-name/li/librevenge/package.nix              |  6 +++++-
 pkgs/by-name/li/librist/package.nix                 |  2 ++
 pkgs/by-name/li/libsecret/package.nix               |  2 ++
 pkgs/by-name/li/libselinux/package.nix              |  2 ++
 pkgs/by-name/li/libshout/package.nix                |  6 +++++-
 pkgs/by-name/li/libspng/package.nix                 |  2 ++
 pkgs/by-name/li/libssh2/package.nix                 |  3 +++
 pkgs/by-name/li/libthai/package.nix                 |  2 ++
 pkgs/by-name/li/libtheora/package.nix               |  2 ++
 pkgs/by-name/li/libtiff/package.nix                 |  2 ++
 pkgs/by-name/li/libusbmuxd/package.nix              |  2 ++
 pkgs/by-name/li/libvorbis/package.nix               |  6 +++++-
 pkgs/by-name/li/libwacom/package.nix                |  2 ++
 pkgs/by-name/li/libwebp/package.nix                 |  6 +++++-
 pkgs/by-name/li/libwpg/package.nix                  |  6 +++++-
 pkgs/by-name/li/libwps/package.nix                  |  6 +++++-
 pkgs/by-name/li/libxkbcommon_8/package.nix          |  2 ++
 pkgs/by-name/li/libxklavier/package.nix             |  2 ++
 pkgs/by-name/li/libxmlb/package.nix                 |  2 ++
 pkgs/by-name/li/libzmf/package.nix                  |  2 ++
 pkgs/by-name/li/lilv/package.nix                    |  2 ++
 pkgs/by-name/md/md4c/package.nix                    |  2 ++
 pkgs/by-name/me/mesa_glu/package.nix                |  2 ++
 pkgs/by-name/mo/modemmanager/package.nix            |  2 ++
 pkgs/by-name/ne/newt/package.nix                    |  6 +++++-
 pkgs/by-name/oc/ocl-icd/package.nix                 |  2 ++
 pkgs/by-name/op/openldap/package.nix                |  2 ++
 pkgs/by-name/op/opusfile/package.nix                |  6 +++++-
 pkgs/by-name/os/ostree/package.nix                  |  2 ++
 pkgs/by-name/pl/playerctl/package.nix               |  2 ++
 pkgs/by-name/po/polkit/package.nix                  |  2 ++
 pkgs/by-name/po/poly2tri-c/package.nix              |  2 ++
 pkgs/by-name/po/portaudio/package.nix               |  2 ++
 pkgs/by-name/qp/qpdf/package.nix                    |  2 ++
 pkgs/by-name/ra/rapidcheck/package.nix              |  6 +++++-
 pkgs/by-name/re/re2/package.nix                     |  2 ++
 pkgs/by-name/ro/roc-toolkit/package.nix             |  2 ++
 pkgs/by-name/rt/rtmpdump/package.nix                |  2 ++
 pkgs/by-name/sd/SDL2_image/package.nix              |  2 ++
 pkgs/by-name/sd/SDL2_ttf/package.nix                |  2 ++
 pkgs/by-name/se/seatd/package.nix                   |  2 ++
 pkgs/by-name/so/sord/package.nix                    |  2 ++
 pkgs/by-name/sp/spdlog/package.nix                  |  6 +++++-
 pkgs/by-name/sp/speechd/package.nix                 |  2 ++
 pkgs/by-name/sr/sratom/package.nix                  |  2 ++
 pkgs/by-name/sr/srt/package.nix                     |  6 +++++-
 pkgs/by-name/ta/taglib/package.nix                  |  6 +++++-
 pkgs/by-name/te/tevent/package.nix                  |  2 ++
 pkgs/by-name/ti/tinysparql/package.nix              |  2 ++
 pkgs/by-name/to/totem-pl-parser/package.nix         |  6 +++++-
 pkgs/by-name/tr/tremor/package.nix                  |  2 ++
 pkgs/by-name/uh/uhttpmock/package.nix               |  2 ++
 pkgs/by-name/um/umockdev/package.nix                |  2 ++
 pkgs/by-name/un/unbound/package.nix                 |  2 ++
 pkgs/by-name/un/unixODBC/package.nix                |  3 +++
 pkgs/by-name/up/upower/package.nix                  |  2 ++
 pkgs/by-name/ut/util-linux/package.nix              |  2 ++
 pkgs/by-name/wo/woff2/package.nix                   |  2 ++
 pkgs/by-name/xa/Xaw3d/package.nix                   |  2 ++
 pkgs/by-name/xc/xcb-imdkit/package.nix              |  2 ++
 pkgs/by-name/xm/xmlsec/package.nix                  |  6 +++++-
 pkgs/by-name/ya/yara/package.nix                    |  2 ++
 pkgs/by-name/ze/zeromq/package.nix                  |  2 ++
 pkgs/by-name/zz/zziplib/package.nix                 |  2 ++
 pkgs/data/themes/adwaita-qt/default.nix             |  2 ++
 pkgs/development/compilers/vala/default.nix         |  2 ++
 .../interpreters/spidermonkey/common.nix            |  2 ++
 pkgs/development/libraries/abseil-cpp/202103.nix    |  6 +++++-
 pkgs/development/libraries/abseil-cpp/202301.nix    |  6 +++++-
 pkgs/development/libraries/abseil-cpp/202401.nix    |  6 +++++-
 pkgs/development/libraries/abseil-cpp/202407.nix    |  6 +++++-
 pkgs/development/libraries/appstream/default.nix    |  2 ++
 pkgs/development/libraries/atkmm/default.nix        |  2 ++
 pkgs/development/libraries/avahi/default.nix        |  2 ++
 pkgs/development/libraries/aws-sdk-cpp/default.nix  |  2 ++
 pkgs/development/libraries/cairomm/1.16.nix         |  2 ++
 pkgs/development/libraries/cairomm/default.nix      |  2 ++
 pkgs/development/libraries/enchant/2.x.nix          |  2 ++
 pkgs/development/libraries/ffmpeg/generic.nix       |  2 ++
 pkgs/development/libraries/fontconfig/default.nix   |  2 ++
 pkgs/development/libraries/gcr/default.nix          |  2 ++
 pkgs/development/libraries/gdk-pixbuf/default.nix   |  2 ++
 pkgs/development/libraries/gegl/default.nix         |  2 ++
 pkgs/development/libraries/glibmm/2.68.nix          |  2 ++
 pkgs/development/libraries/glibmm/default.nix       |  2 ++
 pkgs/development/libraries/gmime/2.nix              |  2 ++
 pkgs/development/libraries/gmime/3.nix              |  2 ++
 pkgs/development/libraries/gmp/6.x.nix              |  6 +++++-
 pkgs/development/libraries/gnutls/default.nix       |  2 ++
 .../libraries/gobject-introspection/default.nix     |  2 ++
 pkgs/development/libraries/gpgme/default.nix        |  2 ++
 pkgs/development/libraries/gssdp/1.6.nix            |  2 ++
 pkgs/development/libraries/gssdp/default.nix        |  2 ++
 .../libraries/gstreamer/base/default.nix            |  2 ++
 .../libraries/gstreamer/core/default.nix            |  2 ++
 pkgs/development/libraries/gtk/2.x.nix              |  2 ++
 pkgs/development/libraries/gtk/3.x.nix              |  2 ++
 pkgs/development/libraries/gtk/4.x.nix              |  2 ++
 pkgs/development/libraries/gtkmm/2.x.nix            |  6 +++++-
 pkgs/development/libraries/gtkmm/3.x.nix            |  2 ++
 pkgs/development/libraries/gtkmm/4.x.nix            |  2 ++
 pkgs/development/libraries/gupnp/1.6.nix            |  2 ++
 pkgs/development/libraries/gupnp/default.nix        |  2 ++
 pkgs/development/libraries/harfbuzz/default.nix     |  2 ++
 pkgs/development/libraries/icu/default.nix          |  2 ++
 pkgs/development/libraries/icu/make-icu.nix         |  6 +++++-
 pkgs/development/libraries/kdb/default.nix          |  2 ++
 pkgs/development/libraries/kerberos/krb5.nix        |  5 ++++-
 pkgs/development/libraries/libadwaita/default.nix   |  2 ++
 pkgs/development/libraries/libbluray/default.nix    |  2 ++
 pkgs/development/libraries/libcanberra/default.nix  |  6 +++++-
 pkgs/development/libraries/libcdr/default.nix       |  6 +++++-
 pkgs/development/libraries/libdvdnav/4.2.1.nix      |  6 +++++-
 pkgs/development/libraries/libdvdnav/default.nix    |  6 +++++-
 pkgs/development/libraries/libepoxy/default.nix     |  2 ++
 pkgs/development/libraries/libgit2/default.nix      |  2 ++
 pkgs/development/libraries/libhandy/0.x.nix         |  2 ++
 pkgs/development/libraries/libhandy/default.nix     |  2 ++
 .../libraries/libimobiledevice/default.nix          |  2 ++
 pkgs/development/libraries/libliftoff/generic.nix   |  2 ++
 pkgs/development/libraries/liblqr-1/default.nix     |  6 +++++-
 .../development/libraries/libmicrohttpd/generic.nix |  6 +++++-
 pkgs/development/libraries/libpng/12.nix            |  4 ++++
 pkgs/development/libraries/libpng/default.nix       |  4 ++++
 pkgs/development/libraries/librdf/rasqal.nix        |  6 +++++-
 pkgs/development/libraries/librdf/redland.nix       |  2 ++
 pkgs/development/libraries/libressl/default.nix     |  6 +++++-
 pkgs/development/libraries/librest/1.0.nix          |  2 ++
 pkgs/development/libraries/librest/default.nix      |  2 ++
 pkgs/development/libraries/librsvg/default.nix      |  2 ++
 pkgs/development/libraries/libsndfile/default.nix   |  2 ++
 pkgs/development/libraries/libsoup/3.x.nix          |  2 ++
 pkgs/development/libraries/libsoup/default.nix      |  2 ++
 pkgs/development/libraries/libusb-compat/0.1.nix    |  2 ++
 pkgs/development/libraries/libva/1.nix              |  2 ++
 pkgs/development/libraries/libva/default.nix        |  2 ++
 pkgs/development/libraries/libwpd/0.8.nix           |  2 ++
 pkgs/development/libraries/libwpd/default.nix       |  6 +++++-
 pkgs/development/libraries/libxmlxx/v3.nix          |  2 ++
 pkgs/development/libraries/libxslt/default.nix      |  2 ++
 pkgs/development/libraries/malcontent/ui.nix        |  2 ++
 pkgs/development/libraries/mbedtls/generic.nix      |  2 ++
 pkgs/development/libraries/ncurses/default.nix      |  2 ++
 pkgs/development/libraries/nettle/generic.nix       |  7 +++++--
 pkgs/development/libraries/nss/generic.nix          |  2 ++
 pkgs/development/libraries/nuspell/default.nix      |  2 ++
 pkgs/development/libraries/openexr/3.nix            |  2 ++
 pkgs/development/libraries/openssl/default.nix      |  5 ++++-
 pkgs/development/libraries/pango/default.nix        |  2 ++
 pkgs/development/libraries/pangomm/2.42.nix         |  2 ++
 pkgs/development/libraries/pangomm/2.48.nix         |  2 ++
 pkgs/development/libraries/pangomm/default.nix      |  2 ++
 pkgs/development/libraries/pcre/default.nix         |  6 +++++-
 pkgs/development/libraries/pcre2/default.nix        |  6 +++++-
 pkgs/development/libraries/pipewire/default.nix     |  2 ++
 pkgs/development/libraries/pipewire/wireplumber.nix |  2 ++
 pkgs/development/libraries/poppler/default.nix      |  2 ++
 pkgs/development/libraries/protobuf/generic.nix     |  2 ++
 pkgs/development/libraries/qca/default.nix          |  2 ++
 pkgs/development/libraries/qt-5/modules/qtbase.nix  |  2 ++
 .../libraries/qt-6/modules/qtbase/default.nix       |  2 ++
 pkgs/development/libraries/readline/7.0.nix         |  2 ++
 pkgs/development/libraries/readline/8.2.nix         |  6 +++++-
 pkgs/development/libraries/tk/generic.nix           |  2 ++
 pkgs/development/libraries/tpm2-tss/default.nix     |  2 ++
 pkgs/development/libraries/wayland/default.nix      |  2 ++
 .../libraries/webrtc-audio-processing/0.3.nix       |  2 ++
 .../libraries/webrtc-audio-processing/default.nix   |  2 ++
 pkgs/development/libraries/wlroots/default.nix      |  2 ++
 .../python-modules/dbus-python/default.nix          |  2 ++
 pkgs/development/python-modules/pycairo/default.nix |  2 ++
 pkgs/development/python-modules/pygobject/3.nix     |  6 +++++-
 .../python2-modules/pygobject/default.nix           |  6 +++++-
 pkgs/development/tools/misc/lttng-ust/generic.nix   |  6 +++++-
 pkgs/kde/frameworks/attica/default.nix              |  7 ++++++-
 pkgs/kde/frameworks/kguiaddons/default.nix          |  6 +++++-
 pkgs/kde/frameworks/kwindowsystem/default.nix       |  2 ++
 pkgs/kde/misc/polkit-qt-1/default.nix               |  6 +++++-
 pkgs/kde/plasma/kwayland/default.nix                |  6 +++++-
 pkgs/misc/apulse/pressureaudio.nix                  |  4 ++++
 pkgs/misc/cups/default.nix                          |  2 ++
 pkgs/os-specific/linux/iptables/default.nix         |  2 ++
 pkgs/os-specific/linux/libbpf/0.x.nix               |  6 +++++-
 pkgs/os-specific/linux/lvm2/common.nix              |  6 +++++-
 pkgs/os-specific/linux/udisks/2-default.nix         |  2 ++
 pkgs/os-specific/linux/v4l-utils/default.nix        |  2 ++
 pkgs/servers/pulseaudio/default.nix                 |  2 ++
 pkgs/servers/samba/4.x.nix                          |  2 ++
 pkgs/servers/sql/postgresql/libpq.nix               |  2 ++
 pkgs/tools/inputmethods/fcitx5/default.nix          |  2 ++
 pkgs/tools/inputmethods/ibus/default.nix            |  2 ++
 pkgs/tools/inputmethods/m17n-lib/default.nix        |  2 ++
 pkgs/tools/inputmethods/m17n-lib/otf.nix            |  2 ++
 pkgs/tools/networking/networkmanager/default.nix    |  2 ++
 pkgs/tools/networking/openconnect/common.nix        |  2 ++
 .../tools/package-management/packagekit/default.nix |  2 ++
 pkgs/tools/package-management/packagekit/qt.nix     |  2 ++
 pkgs/tools/security/stoken/default.nix              |  2 ++
 pkgs/tools/typesetting/tex/texlive/bin.nix          |  2 ++
 pkgs/top-level/all-packages.nix                     |  4 ++++
 315 files changed, 821 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index c04bada3d3ed..6c27568fff7f 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   libtool,
   bzip2Support ? true,
   bzip2,
@@ -126,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     libtool
   ];
 
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index e5e552f299f9..9c654a1febdd 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -5,6 +5,7 @@
   replaceVars,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   intltool,
   babl,
   gegl,
@@ -95,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       autoreconfHook # hardcode-plugin-interpreters.patch changes Makefile.am
       pkg-config
+      autoPatchPcHook
       intltool
       gettext
       makeWrapper
diff --git a/pkgs/applications/graphics/tesseract/tesseract3.nix b/pkgs/applications/graphics/tesseract/tesseract3.nix
index 4d3a97ade7dd..8973c2f9a8b4 100644
--- a/pkgs/applications/graphics/tesseract/tesseract3.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract3.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   leptonica,
   libpng,
   libtiff,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
 
diff --git a/pkgs/applications/graphics/tesseract/tesseract4.nix b/pkgs/applications/graphics/tesseract/tesseract4.nix
index 96ce6dda1ead..14918382e7a1 100644
--- a/pkgs/applications/graphics/tesseract/tesseract4.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract4.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   autoconf-archive,
   pkg-config,
+  autoPatchPcHook,
   leptonica,
   libpng,
   libtiff,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
     autoconf-archive
   ];
diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index 22059873e4bb..b727c8eece42 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   curl,
   leptonica,
   libarchive,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
 
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4edc2c35c49e..fff4c70656ee 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -49,6 +49,7 @@
   openalSoft,
   pipewire,
   pkg-config,
+  autoPatchPcHook,
   python3,
   rubberband,
   shaderc, # instead of spirv-cross
@@ -156,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       buildPackages.darwin.sigtool
diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index c236ebf9c706..c5ac50dcd16b 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   replaceVars,
   pkg-config,
+  autoPatchPcHook,
   glib,
   shadow,
   gobject-introspection,
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       vala
     ]
diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index aa7fa40daba8..de22b4f3e8c4 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   alsa-topology-conf,
   alsa-ucm-conf,
+  autoPatchPcHook,
   testers,
 }:
 
@@ -16,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jE/zdVPL6JYY4Yfkx3n3GpuyqLJ7kfh+1AmHzJIz2PY=";
   };
 
+  nativeBuildInputs = [ autoPatchPcHook ];
+
   patches =
     [
       # Add a "libs" field to the syntax recognized in the /etc/asound.conf file.
diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index 1f23af533b76..f3a4c6128eb2 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -16,6 +16,7 @@
   libxcrypt,
   cyrus_sasl,
   autoreconfHook,
+  autoPatchPcHook,
 }:
 
 assert sslSupport -> openssl != null;
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
+    autoPatchPcHook
   ];
 
   configureFlags =
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 761b2a5741f1..b331b5eece39 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   buildPackages,
   withIntrospection ?
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
       ninja
       pkg-config
       makeWrapper
+      autoPatchPcHook
     ]
     ++ lib.optionals withIntrospection [
       gobject-introspection
diff --git a/pkgs/by-name/ay/ayatana-ido/package.nix b/pkgs/by-name/ay/ayatana-ido/package.nix
index 904788c65c51..28f7a91db739 100644
--- a/pkgs/by-name/ay/ayatana-ido/package.nix
+++ b/pkgs/by-name/ay/ayatana-ido/package.nix
@@ -5,6 +5,7 @@
   gtk3,
   lib,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
 }:
 
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
     cmake
     glib # for glib-mkenums
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ gtk3 ];
diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index bfccb384280f..73ec57bec127 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gi-docgen,
   gobject-introspection,
   lcms2,
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gi-docgen
     gobject-introspection
     vala
diff --git a/pkgs/by-name/br/brotli/package.nix b/pkgs/by-name/br/brotli/package.nix
index ec7ea22ddaa4..33a61b8fb339 100644
--- a/pkgs/by-name/br/brotli/package.nix
+++ b/pkgs/by-name/br/brotli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  autoPatchPcHook,
   staticOnly ? stdenv.hostPlatform.isStatic,
   testers,
 }:
@@ -32,7 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   cmakeFlags = lib.optional staticOnly "-DBUILD_SHARED_LIBS=OFF";
 
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index d8a4365afe6f..527ee8bd45fa 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3,
   docbook_xsl,
   fontconfig,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
     ];
 
diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index 963b8567fa0b..4fa80173a2c0 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -7,6 +7,7 @@
   glib,
   polkit,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   gusb,
   lcms2,
@@ -88,6 +89,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       shared-mime-info
       vala
       wrapGAppsNoGuiHook
diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 3e2b74a4d588..167455848e36 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -8,6 +8,7 @@
   openssl,
   libuuid,
   pkg-config,
+  autoPatchPcHook,
   popt,
   nixosTests,
   libargon2,
@@ -76,7 +77,10 @@ stdenv.mkDerivation rec {
     ]
     ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ] ++ lib.optionals rebuildMan [ asciidoctor ];
   propagatedBuildInputs = [
     lvm2
     json_c
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index fe28b750ab15..6ab923ff8336 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -57,6 +57,8 @@
   zlib,
   zstdSupport ? false,
   zstd,
+  patchPcFiles ? false,
+  autoPatchPcHook,
 
   # for passthru.tests
   coeurl,
@@ -130,10 +132,13 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-liconv";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    perl
-  ] ++ lib.optionals stdenv.hostPlatform.isOpenBSD [ autoreconfHook ];
+  nativeBuildInputs =
+    [
+      pkg-config
+      perl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isOpenBSD [ autoreconfHook ]
+    ++ lib.optional patchPcFiles [ autoPatchPcHook ];
 
   # Zlib and OpenSSL must be propagated because `libcurl.la' contains
   # "-lz -lssl", which aren't necessary direct build inputs of
diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index e5e4854aadbd..ace2c1f499e6 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   buildPackages,
   pkg-config,
+  autoPatchPcHook,
   expat,
   gettext,
   libiconv,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     gettext
     glib
   ];
diff --git a/pkgs/by-name/db/dbus_cplusplus/package.nix b/pkgs/by-name/db/dbus_cplusplus/package.nix
index 34094c14ba6d..966e27a73ade 100644
--- a/pkgs/by-name/db/dbus_cplusplus/package.nix
+++ b/pkgs/by-name/db/dbus_cplusplus/package.nix
@@ -6,6 +6,7 @@
   dbus,
   glib,
   pkg-config,
+  autoPatchPcHook,
   expat,
 }:
 
@@ -59,7 +60,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     dbus
     glib
diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 0984e2d5eed3..58d5a5ed7723 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -9,6 +9,7 @@
   vala,
   libxslt,
   pkg-config,
+  autoPatchPcHook,
   glib,
   bash-completion,
   dbus,
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       libxslt
       glib
diff --git a/pkgs/by-name/eg/egl-wayland/package.nix b/pkgs/by-name/eg/egl-wayland/package.nix
index 2756fdc2ceb9..ff38ebf389b9 100644
--- a/pkgs/by-name/eg/egl-wayland/package.nix
+++ b/pkgs/by-name/eg/egl-wayland/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   eglexternalplatform,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   wayland-scanner,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     wayland-scanner
   ];
 
diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index f07ab5b6aebc..fa47b35abb53 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   musl-fts,
   musl-obstack,
   m4,
@@ -92,6 +93,7 @@ stdenv.mkDerivation rec {
       flex
       gettext
       bzip2
+      autoPatchPcHook
     ]
     ++ lib.optional enableDebuginfod pkg-config
     ++ lib.optional (stdenv.targetPlatform.useLLVM or false) autoreconfHook;
diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index f86a8cacab9d..7137403a4bc4 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   doxygen,
   gettext,
   graphviz,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    autoPatchPcHook
     doxygen
     gettext
     graphviz
diff --git a/pkgs/by-name/fc/fcft/package.nix b/pkgs/by-name/fc/fcft/package.nix
index be0327dcc688..0abf5599f873 100644
--- a/pkgs/by-name/fc/fcft/package.nix
+++ b/pkgs/by-name/fc/fcft/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitea,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   scdoc,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     scdoc
diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 7c5bd5c6fc44..e2bf574c2d99 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -1,5 +1,6 @@
 {
   cmake,
+  autoPatchPcHook,
   doxygen,
   fetchFromGitHub,
   graphviz,
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    autoPatchPcHook
     doxygen
     graphviz
     pandoc
diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 42620c2c4b7d..741eede9f36e 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -41,6 +41,7 @@
   ostree,
   p11-kit,
   pkg-config,
+  autoPatchPcHook,
   polkit,
   python3,
   runCommand,
@@ -175,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       pkg-config
       validatePkgConfig
+      autoPatchPcHook
       wayland-scanner
       wrapGAppsNoGuiHook
     ]
diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 789f290cd987..745692d56e1d 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   buildPackages,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   alsa-lib,
   glib,
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     buildPackages.stdenv.cc
     pkg-config
+    autoPatchPcHook
     cmake
   ];
 
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index a1644a35a3fb..8bb31de101fc 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -5,6 +5,7 @@
   buildPackages,
   pkgsHostHost,
   pkg-config,
+  autoPatchPcHook,
   which,
   makeWrapper,
   zlib,
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       which
       __flattenIncludeHackHook
     ]
diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index cadb226b1190..60f2b6616341 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -6,6 +6,7 @@
   autoconf,
   automake,
   pkg-config,
+  autoPatchPcHook,
   zlib,
   libpng,
   libjpeg,
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
     autoconf
     automake
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/ge/geoclue2/package.nix b/pkgs/by-name/ge/geoclue2/package.nix
index 0abca745cb33..d729fe5a3682 100644
--- a/pkgs/by-name/ge/geoclue2/package.nix
+++ b/pkgs/by-name/ge/geoclue2/package.nix
@@ -7,6 +7,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   docbook-xsl-nons,
   docbook_xml_dtd_412,
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       intltool
       meson
       ninja
diff --git a/pkgs/by-name/ge/geocode-glib/package.nix b/pkgs/by-name/ge/geocode-glib/package.nix
index 9461c9fcb412..6a77a6e788f0 100644
--- a/pkgs/by-name/ge/geocode-glib/package.nix
+++ b/pkgs/by-name/ge/geocode-glib/package.nix
@@ -6,6 +6,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   gtk-doc,
   docbook-xsl-nons,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       gtk-doc
       docbook-xsl-nons
diff --git a/pkgs/by-name/ge/gexiv2/package.nix b/pkgs/by-name/ge/gexiv2/package.nix
index 54b173d08aca..657527685a3f 100644
--- a/pkgs/by-name/ge/gexiv2/package.nix
+++ b/pkgs/by-name/ge/gexiv2/package.nix
@@ -6,6 +6,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   exiv2,
   glib,
   gnome,
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gobject-introspection
       vala
       gtk-doc
diff --git a/pkgs/by-name/gl/glib-testing/package.nix b/pkgs/by-name/gl/glib-testing/package.nix
index 63fa21fe38b5..ca366c92da3b 100644
--- a/pkgs/by-name/gl/glib-testing/package.nix
+++ b/pkgs/by-name/gl/glib-testing/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index f252df75413f..a39b35d8e35c 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -22,6 +22,7 @@
   libxslt,
   docutils,
   gi-docgen,
+  autoPatchPcHook,
   # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
   util-linuxMinimal ? null,
   buildPackages,
@@ -207,6 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.wrapPython # for patchPythonScript
       gettext
       libxslt
+      autoPatchPcHook
     ]
     ++ lib.optionals withIntrospection [
       gi-docgen
diff --git a/pkgs/by-name/gn/gnome-autoar/package.nix b/pkgs/by-name/gn/gnome-autoar/package.nix
index aefc9e0c1fe5..a71ad75ee1a7 100644
--- a/pkgs/by-name/gn/gnome-autoar/package.nix
+++ b/pkgs/by-name/gn/gnome-autoar/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gnome,
   gtk3,
   glib,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     vala
   ];
 
diff --git a/pkgs/by-name/gn/gnome-desktop/package.nix b/pkgs/by-name/gn/gnome-desktop/package.nix
index a7b599ae12a5..6c5e62aa00b6 100644
--- a/pkgs/by-name/gn/gnome-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   replaceVars,
   pkg-config,
+  autoPatchPcHook,
   libxslt,
   ninja,
   gnome,
@@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     gettext
diff --git a/pkgs/by-name/gr/graphene/package.nix b/pkgs/by-name/gr/graphene/package.nix
index 20ad68fb42b3..b08a88925589 100644
--- a/pkgs/by-name/gr/graphene/package.nix
+++ b/pkgs/by-name/gr/graphene/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   nix-update-script,
   pkg-config,
+  autoPatchPcHook,
   meson,
   mesonEmulatorHook,
   ninja,
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       makeWrapper
     ]
diff --git a/pkgs/by-name/gs/gspell/package.nix b/pkgs/by-name/gs/gspell/package.nix
index 6f318a9f790d..7fe971054371 100644
--- a/pkgs/by-name/gs/gspell/package.nix
+++ b/pkgs/by-name/gs/gspell/package.nix
@@ -9,6 +9,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   vala,
   mesonEmulatorHook,
   gtk3,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       vala
     ]
     ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
diff --git a/pkgs/by-name/gt/gtk-layer-shell/package.nix b/pkgs/by-name/gt/gtk-layer-shell/package.nix
index 195c4a56f236..719eca723d69 100644
--- a/pkgs/by-name/gt/gtk-layer-shell/package.nix
+++ b/pkgs/by-name/gt/gtk-layer-shell/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [
     pkg-config
+    autoPatchPcHook
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gt/gts/package.nix b/pkgs/by-name/gt/gts/package.nix
index db962cb7fab3..2044d40f4046 100644
--- a/pkgs/by-name/gt/gts/package.nix
+++ b/pkgs/by-name/gt/gts/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   pkg-config,
+  autoPatchPcHook,
   autoreconfHook,
   gettext,
   glib,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
     glib # required to satisfy AM_PATH_GLIB_2_0
   ];
diff --git a/pkgs/by-name/gu/gupnp-av/package.nix b/pkgs/by-name/gu/gupnp-av/package.nix
index bcfef88811f8..5886926cee53 100644
--- a/pkgs/by-name/gu/gupnp-av/package.nix
+++ b/pkgs/by-name/gu/gupnp-av/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gtk-doc,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     gtk-doc
diff --git a/pkgs/by-name/gu/gupnp-dlna/package.nix b/pkgs/by-name/gu/gupnp-dlna/package.nix
index 848303ff58ed..baeb7185f586 100644
--- a/pkgs/by-name/gu/gupnp-dlna/package.nix
+++ b/pkgs/by-name/gu/gupnp-dlna/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gtk-doc,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     gtk-doc
diff --git a/pkgs/by-name/gu/gupnp-igd/package.nix b/pkgs/by-name/gu/gupnp-igd/package.nix
index 7d26c68a68bc..de3e76c19f03 100644
--- a/pkgs/by-name/gu/gupnp-igd/package.nix
+++ b/pkgs/by-name/gu/gupnp-igd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   gettext,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     gettext
diff --git a/pkgs/by-name/gu/gusb/package.nix b/pkgs/by-name/gu/gusb/package.nix
index bbc21fcc2104..19c27631fd25 100644
--- a/pkgs/by-name/gu/gusb/package.nix
+++ b/pkgs/by-name/gu/gusb/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   buildPackages,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals withIntrospection [
       gobject-introspection
diff --git a/pkgs/by-name/in/inih/package.nix b/pkgs/by-name/in/inih/package.nix
index 955216bdbe0d..910f5ca55d54 100644
--- a/pkgs/by-name/in/inih/package.nix
+++ b/pkgs/by-name/in/inih/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
+    autoPatchPcHook
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index 13f0949c976c..f225e95a86b9 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -8,6 +8,7 @@
   libjpeg,
   darwin,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
   enableHEIFCodec ? true,
   enableJPGCodec ? true,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index 9722f53dba4e..4e62ee68662c 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -9,6 +9,7 @@
   ninja,
   nixosTests,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       glib
       libxslt
diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index 5b5ecaa1d330..6635c72b27f2 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gfortran,
+  autoPatchPcHook,
   cmake,
   shared ? true,
   # Compile with ILP64 interface
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     gfortran
     cmake
+    autoPatchPcHook
   ];
 
   # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
diff --git a/pkgs/by-name/ld/ldb/package.nix b/pkgs/by-name/ld/ldb/package.nix
index a83148a6b8e0..b58a8c589467 100644
--- a/pkgs/by-name/ld/ldb/package.nix
+++ b/pkgs/by-name/ld/ldb/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   python3,
   pkg-config,
+  autoPatchPcHook,
   readline,
   tdb,
   talloc,
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     python3
     wafHook
     libxslt
diff --git a/pkgs/by-name/le/lensfun/package.nix b/pkgs/by-name/le/lensfun/package.nix
index c6d058c55b67..35eeb4487450 100644
--- a/pkgs/by-name/le/lensfun/package.nix
+++ b/pkgs/by-name/le/lensfun/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   glib,
   zlib,
   libpng,
@@ -50,6 +51,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     python3
     python3Packages.setuptools
     python3Packages.lxml # For the db converison
diff --git a/pkgs/by-name/li/libabw/package.nix b/pkgs/by-name/li/libabw/package.nix
index a6c8be817e80..4d0cf8ade980 100644
--- a/pkgs/by-name/li/libabw/package.nix
+++ b/pkgs/by-name/li/libabw/package.nix
@@ -6,6 +6,7 @@
   doxygen,
   gperf,
   pkg-config,
+  autoPatchPcHook,
   librevenge,
   libxml2,
   perl,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     gperf
     perl
     pkg-config
+    autoPatchPcHook
   ];
   buildInputs = [
     boost
diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 8e6b7d0fe83c..af7919b16d15 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -7,6 +7,7 @@
   perl,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   python3,
   enableVmaf ? true,
   libvmaf,
@@ -50,6 +51,7 @@ stdenv.mkDerivation rec {
     perl
     cmake
     pkg-config
+    autoPatchPcHook
     python3
   ];
 
diff --git a/pkgs/by-name/li/libappindicator/package.nix b/pkgs/by-name/li/libappindicator/package.nix
index 8de5d08ed941..8f80ec7c87a7 100644
--- a/pkgs/by-name/li/libappindicator/package.nix
+++ b/pkgs/by-name/li/libappindicator/package.nix
@@ -3,6 +3,7 @@
   fetchgit,
   lib,
   pkg-config,
+  autoPatchPcHook,
   autoreconfHook,
   glib,
   dbus-glib,
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
     vala
     gobject-introspection
diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index bf43230d9333..eaa2ee669e7f 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -11,6 +11,7 @@
   lzo,
   openssl,
   pkg-config,
+  autoPatchPcHook,
   sharutils,
   xz,
   zlib,
@@ -98,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     glibcLocalesUtf8 # test_I test requires an UTF-8 locale
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ba3fa9a74633..4e37715d2da7 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   yasm,
   freetype,
   fribidi,
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     yasm
   ];
 
diff --git a/pkgs/by-name/li/libassuan/package.nix b/pkgs/by-name/li/libassuan/package.nix
index 4c6fbea82951..553a80af36e9 100644
--- a/pkgs/by-name/li/libassuan/package.nix
+++ b/pkgs/by-name/li/libassuan/package.nix
@@ -2,6 +2,7 @@
   fetchurl,
   lib,
   stdenv,
+  autoPatchPcHook,
   gettext,
   npth,
   libgpg-error,
@@ -26,9 +27,11 @@ stdenv.mkDerivation rec {
   outputBin = "dev"; # libassuan-config
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ autoPatchPcHook ];
   buildInputs = [
     npth
     gettext
+    libgpg-error
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/li/libavc1394/package.nix b/pkgs/by-name/li/libavc1394/package.nix
index 7a58f151c927..169d3a703531 100644
--- a/pkgs/by-name/li/libavc1394/package.nix
+++ b/pkgs/by-name/li/libavc1394/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libraw1394,
   argp-standalone,
 }:
@@ -17,7 +18,10 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isMusl argp-standalone;
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ libraw1394 ];
 
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMusl "-largp";
diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index b6855d280c1d..f954d6e75032 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -6,6 +6,7 @@
   libaom,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   zlib,
   libpng,
   libjpeg,
@@ -79,6 +80,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     gdk-pixbuf
     makeWrapper
   ];
diff --git a/pkgs/by-name/li/libayatana-appindicator/package.nix b/pkgs/by-name/li/libayatana-appindicator/package.nix
index 86eb9214c197..9bd1cd306a4d 100644
--- a/pkgs/by-name/li/libayatana-appindicator/package.nix
+++ b/pkgs/by-name/li/libayatana-appindicator/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   gtk-doc,
   gtk3,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     cmake
     gtk-doc
     vala
diff --git a/pkgs/by-name/li/libayatana-indicator/package.nix b/pkgs/by-name/li/libayatana-indicator/package.nix
index 852c61d3ea13..e88175be29ae 100644
--- a/pkgs/by-name/li/libayatana-indicator/package.nix
+++ b/pkgs/by-name/li/libayatana-indicator/package.nix
@@ -6,6 +6,7 @@
   gtk3,
   lib,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
 }:
 
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
     cmake
     glib # for glib-mkenums
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ gtk3 ];
diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index c44e74aa0e59..f8c4cbe6d38b 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   docbook_xml_dtd_43,
   python3,
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     makeBinaryWrapper
     pkg-config
+    autoPatchPcHook
     python3
   ];
 
diff --git a/pkgs/by-name/li/libbsd/package.nix b/pkgs/by-name/li/libbsd/package.nix
index 0bc9d73d4de8..b96779d3019a 100644
--- a/pkgs/by-name/li/libbsd/package.nix
+++ b/pkgs/by-name/li/libbsd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  autoPatchPcHook,
   libmd,
   gitUpdater,
 }:
@@ -26,7 +27,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ libmd ];
 
   patches = [
diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index b9e321fd4dcf..ef1e92eba328 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   makeFontsConf,
   openssl,
   libdrm,
@@ -96,6 +97,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3
     python3Packages.jinja2
     python3Packages.pyyaml
diff --git a/pkgs/by-name/li/libcmis/package.nix b/pkgs/by-name/li/libcmis/package.nix
index 6eb64381b979..fcf99d32bc38 100644
--- a/pkgs/by-name/li/libcmis/package.nix
+++ b/pkgs/by-name/li/libcmis/package.nix
@@ -6,6 +6,7 @@
   boost,
   libxml2,
   pkg-config,
+  autoPatchPcHook,
   docbook2x,
   curl,
   autoreconfHook,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     docbook2x
   ];
   buildInputs = [
diff --git a/pkgs/by-name/li/libdbusmenu/package.nix b/pkgs/by-name/li/libdbusmenu/package.nix
index 504b1954d068..75b925aeefba 100644
--- a/pkgs/by-name/li/libdbusmenu/package.nix
+++ b/pkgs/by-name/li/libdbusmenu/package.nix
@@ -4,6 +4,7 @@
   lib,
   file,
   pkg-config,
+  autoPatchPcHook,
   intltool,
   glib,
   dbus-glib,
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     vala
     pkg-config
+    autoPatchPcHook
     intltool
     gobject-introspection
   ];
diff --git a/pkgs/by-name/li/libde265/package.nix b/pkgs/by-name/li/libde265/package.nix
index 13842a96aca6..0705c8128095 100644
--- a/pkgs/by-name/li/libde265/package.nix
+++ b/pkgs/by-name/li/libde265/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  autoPatchPcHook,
 
   callPackage,
 
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/libdecor/package.nix b/pkgs/by-name/li/libdecor/package.nix
index 063ad2f6059c..2f69b82d1111 100644
--- a/pkgs/by-name/li/libdecor/package.nix
+++ b/pkgs/by-name/li/libdecor/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitLab,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   wayland,
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     wayland-scanner
   ];
 
diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 9ddf95cdbc1c..f85322f5f46b 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   docutils,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     docutils
diff --git a/pkgs/by-name/li/libe-book/package.nix b/pkgs/by-name/li/libe-book/package.nix
index a0caf1528978..dcb3af958d53 100644
--- a/pkgs/by-name/li/libe-book/package.nix
+++ b/pkgs/by-name/li/libe-book/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   gperf,
   pkg-config,
+  autoPatchPcHook,
   librevenge,
   libxml2,
   boost,
@@ -28,7 +29,10 @@ stdenv.mkDerivation rec {
       "TRUE, TRUE, &status)" \
       "true, true, &status)"
   '';
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   buildInputs = [
     gperf
diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
index 9dc3f0df4f30..6f5041535376 100644
--- a/pkgs/by-name/li/libei/package.nix
+++ b/pkgs/by-name/li/libei/package.nix
@@ -8,6 +8,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   protobuf,
   protobufc,
   systemd,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     (buildPackages.python3.withPackages (
       ps: with ps; [
         attrs
diff --git a/pkgs/by-name/li/libepubgen/package.nix b/pkgs/by-name/li/libepubgen/package.nix
index 4f02f5759846..d5f413afac54 100644
--- a/pkgs/by-name/li/libepubgen/package.nix
+++ b/pkgs/by-name/li/libepubgen/package.nix
@@ -4,6 +4,7 @@
   fetchgit,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   boost,
   cppunit,
   librevenge,
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
index 3f425a644a78..efc4651d4cdb 100644
--- a/pkgs/by-name/li/libetonyek/package.nix
+++ b/pkgs/by-name/li/libetonyek/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   boost,
   cppunit,
   glm,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libevent/package.nix b/pkgs/by-name/li/libevent/package.nix
index 42c2d2fe120e..9129a525a7b6 100644
--- a/pkgs/by-name/li/libevent/package.nix
+++ b/pkgs/by-name/li/libevent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   findutils,
+  autoPatchPcHook,
   fixDarwinDylibNames,
   updateAutotoolsGnuConfigScriptsHook,
   sslSupport ? true,
@@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     updateAutotoolsGnuConfigScriptsHook
+    autoPatchPcHook
   ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   buildInputs =
diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index f8e75b6acb8b..68762e3edf02 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   hidapi,
   libcbor,
   openssl,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 4ac7d48213e2..b2cba5c72768 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchPcHook,
   gettext,
   libgpg-error,
   enableCapabilities ? false,
@@ -38,7 +39,9 @@ stdenv.mkDerivation rec {
   hardeningDisable = lib.optional stdenv.cc.isClang "fortify";
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-
+  nativeBuildInputs = [
+    autoPatchPcHook
+  ];
   buildInputs =
     [ libgpg-error ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gettext
diff --git a/pkgs/by-name/li/libgdata/package.nix b/pkgs/by-name/li/libgdata/package.nix
index b3ce0ce8aab6..63895676d47b 100644
--- a/pkgs/by-name/li/libgdata/package.nix
+++ b/pkgs/by-name/li/libgdata/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   nixosTests,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     vala
   ];
 
diff --git a/pkgs/by-name/li/libgnomekbd/package.nix b/pkgs/by-name/li/libgnomekbd/package.nix
index 88db2b779ea1..a11767c88716 100644
--- a/pkgs/by-name/li/libgnomekbd/package.nix
+++ b/pkgs/by-name/li/libgnomekbd/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   glib,
   gtk3,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     wrapGAppsHook3
     glib
     gobject-introspection
diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index e3101400b22c..9a07b8582b61 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -5,6 +5,7 @@
   buildPackages,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   libusb1,
   libtool,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     gettext
     libtool
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index ea749cf2c63c..aac3a14e9117 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   gtk-doc,
   pkg-config,
+  autoPatchPcHook,
   intltool,
   gettext,
   glib,
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     gtk-doc
     pkg-config
+    autoPatchPcHook
     intltool
     libintl
   ];
diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
index 6e9007b90945..2ece7a55c94b 100644
--- a/pkgs/by-name/li/libgudev/package.nix
+++ b/pkgs/by-name/li/libgudev/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   udev,
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       glib # for glib-mkenums needed during the build
diff --git a/pkgs/by-name/li/libgweather/package.nix b/pkgs/by-name/li/libgweather/package.nix
index a27aa76edcf9..56d5672f3e1e 100644
--- a/pkgs/by-name/li/libgweather/package.nix
+++ b/pkgs/by-name/li/libgweather/package.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   libxml2,
   json-glib,
   glib,
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       glib
       (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
diff --git a/pkgs/by-name/li/libgxps/package.nix b/pkgs/by-name/li/libgxps/package.nix
index 29f5289b5ea2..735a91a5de95 100644
--- a/pkgs/by-name/li/libgxps/package.nix
+++ b/pkgs/by-name/li/libgxps/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   glib,
   gobject-introspection,
   cairo,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
   ];
   buildInputs = [
diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index a5712ece2b82..c422c67859be 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   dav1d,
   rav1e,
   libde265,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     cmake
   ];
 
diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index b774a2207631..3ad814bf5907 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -11,6 +11,7 @@
   ninja,
   perl,
   pkg-config,
+  autoPatchPcHook,
   libical,
   python3,
   tzdata,
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       perl
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals withIntrospection [
       gobject-introspection
diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
index 94261d06dfdb..25af89bfac26 100644
--- a/pkgs/by-name/li/libiec61850/package.nix
+++ b/pkgs/by-name/li/libiec61850/package.nix
@@ -2,6 +2,7 @@
   cmake,
   lib,
   stdenv,
+  autoPatchPcHook,
   fetchFromGitHub,
   gitUpdater,
 }:
@@ -19,7 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
diff --git a/pkgs/by-name/li/libimobiledevice-glue/package.nix b/pkgs/by-name/li/libimobiledevice-glue/package.nix
index 01a0ea4f8494..d78e0b8ae573 100644
--- a/pkgs/by-name/li/libimobiledevice-glue/package.nix
+++ b/pkgs/by-name/li/libimobiledevice-glue/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   libplist,
   nix-update-script,
 }:
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/li/libindicator/package.nix b/pkgs/by-name/li/libindicator/package.nix
index 72bd23985a38..40d1eb707601 100644
--- a/pkgs/by-name/li/libindicator/package.nix
+++ b/pkgs/by-name/li/libindicator/package.nix
@@ -4,6 +4,7 @@
   lib,
   file,
   pkg-config,
+  autoPatchPcHook,
   glib,
   gtkVersion ? "3",
   gtk2,
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     glib
   ];
 
diff --git a/pkgs/by-name/li/libinsane/package.nix b/pkgs/by-name/li/libinsane/package.nix
index c91d4b271132..b9c300bd43ae 100644
--- a/pkgs/by-name/li/libinsane/package.nix
+++ b/pkgs/by-name/li/libinsane/package.nix
@@ -5,6 +5,7 @@
   ninja,
   fetchFromGitLab,
   pkg-config,
+  autoPatchPcHook,
   glib,
   docbook_xsl,
   sane-backends,
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     pkg-config
+    autoPatchPcHook
     ninja
     doxygen
     gtk-doc
diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 0a91d21f128e..08e9f0610808 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -14,6 +14,7 @@
   gdk-pixbuf,
   openexr,
   pkg-config,
+  autoPatchPcHook,
   makeWrapper,
   zlib,
   asciidoc,
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     gdk-pixbuf
     makeWrapper
     asciidoc
diff --git a/pkgs/by-name/li/libksba/package.nix b/pkgs/by-name/li/libksba/package.nix
index e45be78cae0a..ec126e1db0fa 100644
--- a/pkgs/by-name/li/libksba/package.nix
+++ b/pkgs/by-name/li/libksba/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchPcHook,
   gettext,
   libgpg-error,
 }:
@@ -22,6 +23,7 @@ stdenv.mkDerivation rec {
     "info"
   ];
 
+  nativeBuildInputs = [ autoPatchPcHook ];
   buildInputs = [ gettext ];
   propagatedBuildInputs = [ libgpg-error ];
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/by-name/li/liblangtag/package.nix b/pkgs/by-name/li/liblangtag/package.nix
index 8022ca523003..5a8e872e8b31 100644
--- a/pkgs/by-name/li/liblangtag/package.nix
+++ b/pkgs/by-name/li/liblangtag/package.nix
@@ -7,6 +7,7 @@
   gtk-doc,
   gettext,
   pkg-config,
+  autoPatchPcHook,
   glib,
   libxml2,
   gobject-introspection,
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
     gtk-doc
     gettext
     pkg-config
+    autoPatchPcHook
     unzip
     gobject-introspection
   ];
diff --git a/pkgs/by-name/li/libmbim/package.nix b/pkgs/by-name/li/libmbim/package.nix
index 0171aea5490e..aba736168f30 100644
--- a/pkgs/by-name/li/libmbim/package.nix
+++ b/pkgs/by-name/li/libmbim/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   glib,
   python3,
   help2man,
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
     ]
     ++ lib.optionals withDocs [
diff --git a/pkgs/by-name/li/libmtp/package.nix b/pkgs/by-name/li/libmtp/package.nix
index dae6f4450e85..1cb67eaed2b7 100644
--- a/pkgs/by-name/li/libmtp/package.nix
+++ b/pkgs/by-name/li/libmtp/package.nix
@@ -9,6 +9,7 @@
   libtool,
   libusb1,
   pkg-config,
+  autoPatchPcHook,
   buildPackages,
 }:
 
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     gettext
     libtool
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ libiconv ];
diff --git a/pkgs/by-name/li/libmwaw/package.nix b/pkgs/by-name/li/libmwaw/package.nix
index 732db1b4c9b2..6f12d556b7a6 100644
--- a/pkgs/by-name/li/libmwaw/package.nix
+++ b/pkgs/by-name/li/libmwaw/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   boost,
   pkg-config,
+  autoPatchPcHook,
   cppunit,
   zlib,
   libwpg,
@@ -20,7 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-oaOf/Oo/8qenquDCOHfd9JGLVUv4Kw3l186Of2HqjjI=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     boost
     cppunit
diff --git a/pkgs/by-name/li/libmypaint/package.nix b/pkgs/by-name/li/libmypaint/package.nix
index 76a98bb5f219..b6bf41ecd156 100644
--- a/pkgs/by-name/li/libmypaint/package.nix
+++ b/pkgs/by-name/li/libmypaint/package.nix
@@ -9,6 +9,7 @@
   json_c,
   libtool,
   pkg-config,
+  autoPatchPcHook,
   python3,
 }:
 
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
     intltool
     libtool
     pkg-config
+    autoPatchPcHook
     python3
   ];
 
diff --git a/pkgs/by-name/li/libnetfilter_conntrack/package.nix b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
index ff200671af0f..95e8ffd723fa 100644
--- a/pkgs/by-name/li/libnetfilter_conntrack/package.nix
+++ b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libnfnetlink,
   libmnl,
 }:
@@ -20,7 +21,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libmnl ];
   propagatedBuildInputs = [ libnfnetlink ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/li/libnetfilter_log/package.nix b/pkgs/by-name/li/libnetfilter_log/package.nix
index 93d6d4b861f1..e531c8b45797 100644
--- a/pkgs/by-name/li/libnetfilter_log/package.nix
+++ b/pkgs/by-name/li/libnetfilter_log/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libnfnetlink,
   libmnl,
 }:
@@ -18,7 +19,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libmnl ];
   propagatedBuildInputs = [ libnfnetlink ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   meta = with lib; {
     description = "Userspace library providing interface to packets that have been logged by the kernel packet filter";
diff --git a/pkgs/by-name/li/libnftnl/package.nix b/pkgs/by-name/li/libnftnl/package.nix
index a2536ad82ac7..a1d4fdc536d9 100644
--- a/pkgs/by-name/li/libnftnl/package.nix
+++ b/pkgs/by-name/li/libnftnl/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libmnl,
   gitUpdater,
 }:
@@ -20,7 +21,10 @@ stdenv.mkDerivation rec {
     stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
   ) "LDFLAGS=-Wl,--undefined-version";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [ libmnl ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 7cc8166bf6d7..316d6d10f4fd 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3,
   gobject-introspection,
   gtk-doc,
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3
     gobject-introspection
 
diff --git a/pkgs/by-name/li/libnl/package.nix b/pkgs/by-name/li/libnl/package.nix
index 0b579b88f7fe..e68a3b661e6d 100644
--- a/pkgs/by-name/li/libnl/package.nix
+++ b/pkgs/by-name/li/libnl/package.nix
@@ -7,6 +7,7 @@
   bison,
   flex,
   pkg-config,
+  autoPatchPcHook,
   doxygen,
   graphviz,
   mscgen,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     bison
     flex
     pkg-config
+    autoPatchPcHook
     file
     doxygen
     graphviz
diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
index edd43c88da27..5c850222a71b 100644
--- a/pkgs/by-name/li/libnotify/package.nix
+++ b/pkgs/by-name/li/libnotify/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   libxslt,
   docbook-xsl-ns,
   glib,
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       libxslt
       docbook-xsl-ns
       glib # for glib-mkenums needed during the build
diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 3c898afb8a8d..5ac76f88e59b 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -9,6 +9,7 @@
   openssl,
   perl,
   pkg-config,
+  autoPatchPcHook,
   python3,
   stdenv,
   swig,
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     perl # for kernel-doc
     pkg-config
+    autoPatchPcHook
     python3.pythonOnBuildForHost
     swig
   ];
diff --git a/pkgs/by-name/li/libodfgen/package.nix b/pkgs/by-name/li/libodfgen/package.nix
index d48a97088281..c17266e6e7ef 100644
--- a/pkgs/by-name/li/libodfgen/package.nix
+++ b/pkgs/by-name/li/libodfgen/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   boost,
   pkg-config,
+  autoPatchPcHook,
   cppunit,
   zlib,
   libwpg,
@@ -20,7 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Mj5JH5VsjKKrsSyZjjUGcJMKMjF7+WYrBhXdSzkiuDE=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     boost
     cppunit
diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index b9a7c8fd31b5..da59db6bb0ec 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   zlib,
   pkg-config,
+  autoPatchPcHook,
   mpg123,
   libogg,
   libvorbis,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/li/libosinfo/package.nix b/pkgs/by-name/li/libosinfo/package.nix
index c48b1d2c739a..11c4c231bd74 100644
--- a/pkgs/by-name/li/libosinfo/package.nix
+++ b/pkgs/by-name/li/libosinfo/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   gettext,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     vala
diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 72996ff96cef..6d04bf417dfe 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -8,6 +8,7 @@
   libnl,
   libxcrypt,
   pkg-config,
+  autoPatchPcHook,
   withBluez ? false,
   withRemote ? false,
 
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     [
       flex
       bison
+      autoPatchPcHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ]
     ++ lib.optionals withBluez [ bluez.dev ];
diff --git a/pkgs/by-name/li/libpff/package.nix b/pkgs/by-name/li/libpff/package.nix
index 31071f5ac9fb..19aa7861f344 100644
--- a/pkgs/by-name/li/libpff/package.nix
+++ b/pkgs/by-name/li/libpff/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchzip,
   pkg-config,
+  autoPatchPcHook,
   autoreconfHook,
 }:
 
@@ -17,6 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
   outputs = [
diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index d50c722327ac..4708beddeca0 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3Packages,
   vulkan-headers,
   vulkan-loader,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3Packages.jinja2
     python3Packages.glad2
   ];
diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index ad66cd6baebe..fb60946327d6 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
 
   enablePython ? false,
   python3,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = lib.optionals enablePython [
diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index d796d55cf600..41c6171bf45b 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gi-docgen,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gi-docgen
     ]
     ++ lib.optionals (variant != "qt5") [
diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index 67ccc456dc74..80ced7857217 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -14,6 +14,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
   replaceVars,
   vala,
@@ -76,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals withIntrospection [
       gi-docgen
diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index daa61c7d3a1e..b66d41fc858b 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   gtk-doc,
   docbook-xsl-nons,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
     ]
     ++ lib.optionals withMan [
diff --git a/pkgs/by-name/li/libqrtr-glib/package.nix b/pkgs/by-name/li/libqrtr-glib/package.nix
index 852d76906a66..480bb6b0a76d 100644
--- a/pkgs/by-name/li/libqrtr-glib/package.nix
+++ b/pkgs/by-name/li/libqrtr-glib/package.nix
@@ -6,6 +6,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   gtk-doc,
   docbook-xsl-nons,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [
     pkg-config
+    autoPatchPcHook
   ];
 
   nativeBuildInputs =
diff --git a/pkgs/by-name/li/libraqm/package.nix b/pkgs/by-name/li/libraqm/package.nix
index 9df38707bcb3..3f261ff93049 100644
--- a/pkgs/by-name/li/libraqm/package.nix
+++ b/pkgs/by-name/li/libraqm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   freetype,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
   ];
diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index b16a69fea358..8f7d64080fb3 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   lcms2,
   pkg-config,
+  autoPatchPcHook,
 
   # for passthru.tests
   freeimage,
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/librevenge/package.nix b/pkgs/by-name/li/librevenge/package.nix
index db56de87c844..e04ba253f7f5 100644
--- a/pkgs/by-name/li/librevenge/package.nix
+++ b/pkgs/by-name/li/librevenge/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   boost,
   pkg-config,
+  autoPatchPcHook,
   cppunit,
   zlib,
 }:
@@ -17,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-EG0MRLtkCLE0i54EZWZvqDuBYXdmWiLNAX6IbBqu6zQ=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     boost
     cppunit
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index f1174833ab29..85f21edde8fc 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   cjson,
   cmocka,
   mbedtls,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 68e71a56f1cb..b2325355e374 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   libxslt,
   python3,
@@ -92,6 +93,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       libxslt # for xsltproc for building man pages
       docbook-xsl-nons
diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index c4d5b7addae8..154f99a0b67b 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -5,6 +5,7 @@
   buildPackages,
   pcre2,
   pkg-config,
+  autoPatchPcHook,
   libsepol,
   enablePython ? false,
   swig ? null,
@@ -63,6 +64,7 @@ stdenv.mkDerivation (
       [
         pkg-config
         python3
+        autoPatchPcHook
       ]
       ++ lib.optionals enablePython [
         python3Packages.pip
diff --git a/pkgs/by-name/li/libshout/package.nix b/pkgs/by-name/li/libshout/package.nix
index 3ba32d1f8e04..50eabd30a421 100644
--- a/pkgs/by-name/li/libshout/package.nix
+++ b/pkgs/by-name/li/libshout/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   openssl,
   libvorbis,
   libtheora,
@@ -41,7 +42,10 @@ stdenv.mkDerivation rec {
   ];
 
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [
     openssl
     libvorbis
diff --git a/pkgs/by-name/li/libspng/package.nix b/pkgs/by-name/li/libspng/package.nix
index 15d8d7cf2a64..c4f610787681 100644
--- a/pkgs/by-name/li/libspng/package.nix
+++ b/pkgs/by-name/li/libspng/package.nix
@@ -6,6 +6,7 @@
   ninja,
   meson,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   libpng,
 }:
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
     ninja
     meson
     pkg-config
+    autoPatchPcHook
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 0239ca729c6a..09458b99480d 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -5,6 +5,8 @@
   openssl,
   zlib,
   windows,
+  autoPatchPcHook,
+  patchPcFiles ? true,
 
   # for passthru.tests
   aria2,
@@ -35,6 +37,7 @@ stdenv.mkDerivation rec {
     "devdoc"
   ];
 
+  nativeBuildInputs = lib.optionals patchPcFiles [ autoPatchPcHook ];
   propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;
 
diff --git a/pkgs/by-name/li/libthai/package.nix b/pkgs/by-name/li/libthai/package.nix
index bde18a051985..b93f2a60ec6f 100644
--- a/pkgs/by-name/li/libthai/package.nix
+++ b/pkgs/by-name/li/libthai/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   installShellFiles,
   pkg-config,
+  autoPatchPcHook,
   libdatrie,
 }:
 
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
     installShellFiles
     (lib.getBin libdatrie)
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ libdatrie ];
diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
index df49f3988c01..2f494bfd4068 100644
--- a/pkgs/by-name/li/libtheora/package.nix
+++ b/pkgs/by-name/li/libtheora/package.nix
@@ -7,6 +7,7 @@
   libogg,
   libvorbis,
   pkg-config,
+  autoPatchPcHook,
   testers,
   validatePkgConfig,
 }:
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     validatePkgConfig
   ];
 
diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index 7dea25c62d01..b4f12dbb3eef 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -6,6 +6,7 @@
 
   cmake,
   pkg-config,
+  autoPatchPcHook,
   sphinx,
 
   lerc,
@@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     sphinx
   ];
 
diff --git a/pkgs/by-name/li/libusbmuxd/package.nix b/pkgs/by-name/li/libusbmuxd/package.nix
index cb77300acec0..b18c7fe48c11 100644
--- a/pkgs/by-name/li/libusbmuxd/package.nix
+++ b/pkgs/by-name/li/libusbmuxd/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   libplist,
   libimobiledevice-glue,
 }:
@@ -22,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libvorbis/package.nix b/pkgs/by-name/li/libvorbis/package.nix
index c5104cafc433..bf3ebee8ffaf 100644
--- a/pkgs/by-name/li/libvorbis/package.nix
+++ b/pkgs/by-name/li/libvorbis/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libogg,
   pkg-config,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +22,10 @@ stdenv.mkDerivation rec {
     "doc"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ libogg ];
 
   doCheck = true;
diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 79505191bcac..7d9e61f7b903 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -6,6 +6,7 @@
   ninja,
   glib,
   pkg-config,
+  autoPatchPcHook,
   udev,
   libevdev,
   libgudev,
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     python3
diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index c47827091eba..4c81e94b0ac3 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   threadingSupport ? true, # multi-threading
   openglSupport ? false,
   libglut,
@@ -54,7 +55,10 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "WEBP_BUILD_LIBWEBPMUX" libwebpmuxSupport)
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
   buildInputs =
     [ ]
     ++ lib.optionals openglSupport [
diff --git a/pkgs/by-name/li/libwpg/package.nix b/pkgs/by-name/li/libwpg/package.nix
index f0cee5d5c87a..75d29e96f45f 100644
--- a/pkgs/by-name/li/libwpg/package.nix
+++ b/pkgs/by-name/li/libwpg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libwpd,
   zlib,
   librevenge,
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
     librevenge
     boost
   ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   meta = with lib; {
     homepage = "https://libwpg.sourceforge.net";
diff --git a/pkgs/by-name/li/libwps/package.nix b/pkgs/by-name/li/libwps/package.nix
index 9b2f54b9b883..6c3af7f0adf5 100644
--- a/pkgs/by-name/li/libwps/package.nix
+++ b/pkgs/by-name/li/libwps/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   boost,
   pkg-config,
+  autoPatchPcHook,
   librevenge,
   zlib,
 }:
@@ -17,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xVEdlAngO446F50EZcHMKW7aBvyDcTVu9Egs2oaIadE=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     boost
     librevenge
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 53cb92844de2..c123638f2a37 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   bison,
   doxygen,
   xkeyboard_config,
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     bison
     doxygen
     xorg.xvfb
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index aacab4527abb..0650f9e91a1c 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   xkeyboard_config,
   libxml2,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     gtk-doc
     docbook_xsl
     gobject-introspection
diff --git a/pkgs/by-name/li/libxmlb/package.nix b/pkgs/by-name/li/libxmlb/package.nix
index 91137b535c89..1a5ac2b08b70 100644
--- a/pkgs/by-name/li/libxmlb/package.nix
+++ b/pkgs/by-name/li/libxmlb/package.nix
@@ -10,6 +10,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3,
   shared-mime-info,
   nixosTests,
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       shared-mime-info
     ]
diff --git a/pkgs/by-name/li/libzmf/package.nix b/pkgs/by-name/li/libzmf/package.nix
index 0d7071ec8059..1c1eabf78719 100644
--- a/pkgs/by-name/li/libzmf/package.nix
+++ b/pkgs/by-name/li/libzmf/package.nix
@@ -9,6 +9,7 @@
   zlib,
   doxygen,
   pkg-config,
+  autoPatchPcHook,
   cppunit,
 }:
 
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     doxygen
     pkg-config
+    autoPatchPcHook
   ];
   configureFlags = [ "--disable-werror" ];
 
diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index 32b0bb70bf36..9b7ca56a8470 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3,
   libsndfile,
   serd,
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3
   ];
   buildInputs = [
diff --git a/pkgs/by-name/md/md4c/package.nix b/pkgs/by-name/md/md4c/package.nix
index 100d49e21abc..03aa6ab71631 100644
--- a/pkgs/by-name/md/md4c/package.nix
+++ b/pkgs/by-name/md/md4c/package.nix
@@ -3,6 +3,7 @@
   cmake,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
 }:
 
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/me/mesa_glu/package.nix b/pkgs/by-name/me/mesa_glu/package.nix
index 8925f15e770f..e51926bfb58f 100644
--- a/pkgs/by-name/me/mesa_glu/package.nix
+++ b/pkgs/by-name/me/mesa_glu/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   libGLX,
   testers,
   gitUpdater,
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
   propagatedBuildInputs = [ libGLX ];
 
diff --git a/pkgs/by-name/mo/modemmanager/package.nix b/pkgs/by-name/mo/modemmanager/package.nix
index 0840191e498f..702992f4ed61 100644
--- a/pkgs/by-name/mo/modemmanager/package.nix
+++ b/pkgs/by-name/mo/modemmanager/package.nix
@@ -8,6 +8,7 @@
   ppp,
   gettext,
   pkg-config,
+  autoPatchPcHook,
   libxslt,
   python3,
   libmbim,
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
       gettext
       glib
       pkg-config
+      autoPatchPcHook
       libxslt
       python3
     ]
diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index 94459d70d674..8363fab42f03 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   stdenv,
   slang,
+  autoPatchPcHook,
   popt,
   python3,
   gettext,
@@ -33,7 +34,10 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [
+    python3
+    autoPatchPcHook
+  ];
   buildInputs =
     [
       slang
diff --git a/pkgs/by-name/oc/ocl-icd/package.nix b/pkgs/by-name/oc/ocl-icd/package.nix
index ba360ae32f75..cc3234223084 100644
--- a/pkgs/by-name/oc/ocl-icd/package.nix
+++ b/pkgs/by-name/oc/ocl-icd/package.nix
@@ -5,6 +5,7 @@
   ruby,
   opencl-headers,
   autoreconfHook,
+  autoPatchPcHook,
   windows,
 }:
 
@@ -22,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     ruby
+    autoPatchPcHook
   ];
 
   buildInputs = [ opencl-headers ] ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.dlfcn ];
diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index e09e212e2d0f..912e2757a583 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -6,6 +6,7 @@
   # dependencies
   cyrus_sasl,
   groff,
+  autoPatchPcHook,
   libsodium,
   libtool,
   openssl,
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     groff
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
index d10a43cfa4f8..cf23a2ebc5d6 100644
--- a/pkgs/by-name/op/opusfile/package.nix
+++ b/pkgs/by-name/op/opusfile/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   openssl,
   libogg,
   libopus,
@@ -17,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "02smwc5ah8nb3a67mnkjzqmrzk43j356hgj2a97s9midq40qd38i";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     openssl
     libogg
diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
index 7164d3656670..1dd24113f091 100644
--- a/pkgs/by-name/os/ostree/package.nix
+++ b/pkgs/by-name/os/ostree/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   gtk-doc,
   nixosTests,
   pkgsCross,
@@ -83,6 +84,7 @@ stdenv.mkDerivation rec {
       automake
       libtool
       pkg-config
+      autoPatchPcHook
       glib
       gtk-doc
       which
diff --git a/pkgs/by-name/pl/playerctl/package.nix b/pkgs/by-name/pl/playerctl/package.nix
index e4a4b10d1e6d..be65d2730516 100644
--- a/pkgs/by-name/pl/playerctl/package.nix
+++ b/pkgs/by-name/pl/playerctl/package.nix
@@ -11,6 +11,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   withDocs ? stdenv.hostPlatform.emulatorAvailable buildPackages,
 }:
 
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals (withDocs && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
       mesonEmulatorHook
diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index dff06f9e1e9c..a9698525c4dc 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   glib,
   expat,
   pam,
@@ -78,6 +79,7 @@ stdenv.mkDerivation rec {
     [
       glib
       pkg-config
+      autoPatchPcHook
       gettext
       meson
       ninja
diff --git a/pkgs/by-name/po/poly2tri-c/package.nix b/pkgs/by-name/po/poly2tri-c/package.nix
index 19d9c6af3782..380d7b5e3e16 100644
--- a/pkgs/by-name/po/poly2tri-c/package.nix
+++ b/pkgs/by-name/po/poly2tri-c/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   glib,
 }:
 
@@ -28,6 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 00098602e013..bfe196a60ffd 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   libjack2,
   pkg-config,
+  autoPatchPcHook,
   which,
 }:
 
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     which
   ];
   buildInputs =
diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 618e9741370b..44f14e550476 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -6,6 +6,7 @@
   libjpeg,
   perl,
   zlib,
+  autoPatchPcHook,
 
   # for passthru.tests
   cups-filters,
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     perl
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ra/rapidcheck/package.nix b/pkgs/by-name/ra/rapidcheck/package.nix
index aefe46093b0e..c7fae4d7dfb7 100644
--- a/pkgs/by-name/ra/rapidcheck/package.nix
+++ b/pkgs/by-name/ra/rapidcheck/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   unstableGitUpdater,
   testers,
 }:
@@ -23,7 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
index 278d63702ed2..1e3c3fe25840 100644
--- a/pkgs/by-name/re/re2/package.nix
+++ b/pkgs/by-name/re/re2/package.nix
@@ -11,6 +11,7 @@
   lib,
   mercurial,
   ninja,
+  autoPatchPcHook,
   python3Packages,
   stdenv,
 }:
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ro/roc-toolkit/package.nix b/pkgs/by-name/ro/roc-toolkit/package.nix
index db097741eaff..aa0d6c3cfa94 100644
--- a/pkgs/by-name/ro/roc-toolkit/package.nix
+++ b/pkgs/by-name/ro/roc-toolkit/package.nix
@@ -6,6 +6,7 @@
   ragel,
   gengetopt,
   pkg-config,
+  autoPatchPcHook,
   libuv,
   openfecSupport ? true,
   openfec,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
     ragel
     gengetopt
     pkg-config
+    autoPatchPcHook
   ];
 
   propagatedBuildInputs =
diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index 11beec3b0141..b49b54d1d69f 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  autoPatchPcHook,
   zlib,
   gnutlsSupport ? false,
   gnutls,
@@ -36,6 +37,7 @@ stdenv.mkDerivation {
     ++ lib.optional opensslSupport "CRYPTO=OPENSSL"
     ++ lib.optional stdenv.hostPlatform.isDarwin "SYS=darwin";
 
+  nativeBuildInputs = [ autoPatchPcHook ];
   propagatedBuildInputs =
     [ zlib ]
     ++ lib.optionals gnutlsSupport [
diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 2672f76d3f8b..42e6d1d0fc0b 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -11,6 +11,7 @@
   libtiff,
   libwebp,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
   zlib,
   # Boolean flags
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/sd/SDL2_ttf/package.nix b/pkgs/by-name/sd/SDL2_ttf/package.nix
index 88b5c8f8ba4a..480f58adbc61 100644
--- a/pkgs/by-name/sd/SDL2_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL2_ttf/package.nix
@@ -7,6 +7,7 @@
   harfbuzz,
   libGL,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
   testers,
   # Boolean flags
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     SDL2
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/se/seatd/package.nix b/pkgs/by-name/se/seatd/package.nix
index d9197f5dafdc..f8aebf4ce173 100644
--- a/pkgs/by-name/se/seatd/package.nix
+++ b/pkgs/by-name/se/seatd/package.nix
@@ -4,6 +4,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   scdoc,
   stdenv,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [
     pkg-config
+    autoPatchPcHook
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/so/sord/package.nix b/pkgs/by-name/so/sord/package.nix
index bec23bbd710c..97fbb8c7e7a3 100644
--- a/pkgs/by-name/so/sord/package.nix
+++ b/pkgs/by-name/so/sord/package.nix
@@ -7,6 +7,7 @@
   ninja,
   pcre2,
   pkg-config,
+  autoPatchPcHook,
   python3,
   serd,
   zix,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3
   ];
   buildInputs = [ pcre2 ];
diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index 8ed1455206c4..80f34dfc77f4 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   fmt,
   catch2_3,
   staticBuild ? stdenv.hostPlatform.isStatic,
@@ -24,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4QZVCounDbtkP+58fejHGWjquWT3b03b9TNGs45dN7c=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
   # Required to build tests, even if they aren't executed
   buildInputs = [ catch2_3 ];
   propagatedBuildInputs = [ fmt ];
diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 2947cf31bdb7..5321c2b8afcf 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -3,6 +3,7 @@
   lib,
   replaceVars,
   pkg-config,
+  autoPatchPcHook,
   fetchurl,
   python3Packages,
   gettext,
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
     gettext
     libtool
diff --git a/pkgs/by-name/sr/sratom/package.nix b/pkgs/by-name/sr/sratom/package.nix
index bcff1fc39ee9..ad5fa6e96a85 100644
--- a/pkgs/by-name/sr/sratom/package.nix
+++ b/pkgs/by-name/sr/sratom/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   serd,
   sord,
   writeScript,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/sr/srt/package.nix b/pkgs/by-name/sr/srt/package.nix
index 6dfb61849ad6..cef3ee53d097 100644
--- a/pkgs/by-name/sr/srt/package.nix
+++ b/pkgs/by-name/sr/srt/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   openssl,
   windows,
 }:
@@ -18,7 +19,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-NLy9GuP4OT/kKAIIDXSHtsmaBzXRuFohFM/aM+46cao=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   buildInputs =
     [
diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 1f93bf749102..018b864b9112 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -5,6 +5,7 @@
   cmake,
   utf8cpp,
   zlib,
+  autoPatchPcHook,
   testers,
 }:
 
@@ -21,7 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   buildInputs = [
     zlib
diff --git a/pkgs/by-name/te/tevent/package.nix b/pkgs/by-name/te/tevent/package.nix
index 93e9c59c7b54..39eedb31b6ec 100644
--- a/pkgs/by-name/te/tevent/package.nix
+++ b/pkgs/by-name/te/tevent/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   python3,
   pkg-config,
+  autoPatchPcHook,
   cmocka,
   readline,
   talloc,
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     which
     python3
     libxslt
diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 0727406f509f..255557607dca 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -7,6 +7,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   asciidoc,
   gobject-introspection,
   buildPackages,
@@ -63,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       asciidoc
       gettext
       glib
diff --git a/pkgs/by-name/to/totem-pl-parser/package.nix b/pkgs/by-name/to/totem-pl-parser/package.nix
index bb565d494e89..dd4672f8ff11 100644
--- a/pkgs/by-name/to/totem-pl-parser/package.nix
+++ b/pkgs/by-name/to/totem-pl-parser/package.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   libxml2,
   gobject-introspection,
@@ -38,7 +39,10 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  depsBuildBuild = [ pkg-config ];
+  depsBuildBuild = [
+    pkg-config
+    autoPatchPcHook
+  ];
   nativeBuildInputs = [
     meson
     ninja
diff --git a/pkgs/by-name/tr/tremor/package.nix b/pkgs/by-name/tr/tremor/package.nix
index e8fb12f8ab9e..a67df95d6e9f 100644
--- a/pkgs/by-name/tr/tremor/package.nix
+++ b/pkgs/by-name/tr/tremor/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   libogg,
 }:
 
@@ -31,6 +32,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
   propagatedBuildInputs = [ libogg ];
 
diff --git a/pkgs/by-name/uh/uhttpmock/package.nix b/pkgs/by-name/uh/uhttpmock/package.nix
index 191347e72259..ab839e51ce6e 100644
--- a/pkgs/by-name/uh/uhttpmock/package.nix
+++ b/pkgs/by-name/uh/uhttpmock/package.nix
@@ -6,6 +6,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gtk-doc,
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gobject-introspection
       vala
       gtk-doc
diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index 2c56857f401c..6a9ee9caea81 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -12,6 +12,7 @@
   mesonEmulatorHook,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   python3,
   replaceVars,
   systemdMinimal,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       vala
     ]
     ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index a91611b20089..93501c8c48a4 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -14,6 +14,7 @@
   swig,
   dns-root-data,
   pkg-config,
+  autoPatchPcHook,
   makeWrapper,
   symlinkJoin,
   bison,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withDNSTAP [ protobufc ]
     ++ [
       pkg-config
+      autoPatchPcHook
       flex
       bison
     ]
diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
index 62787cb2228b..103ad1b48f1f 100644
--- a/pkgs/by-name/un/unixODBC/package.nix
+++ b/pkgs/by-name/un/unixODBC/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
   };
 
+  nativebuildInputs = [ autoPatchPcHook ];
+
   configureFlags = [
     "--disable-gui"
     "--sysconfdir=/etc"
diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index 723f129d1aab..aa6f947ca83b 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   makeWrapper,
   pkg-config,
+  autoPatchPcHook,
   libxslt,
   meson,
   ninja,
@@ -89,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxslt
       makeWrapper
       pkg-config
+      autoPatchPcHook
       glib
     ]
     ++ lib.optionals withIntrospection [
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index c71abfeeca7d..afc6ce9b575c 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   zlib,
   shadow,
   capabilitiesSupport ? stdenv.hostPlatform.isLinux,
@@ -135,6 +136,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       installShellFiles
     ]
     ++ lib.optionals translateManpages [ po4a ]
diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
index ef5a9a5e006c..3a3f3447fa6d 100644
--- a/pkgs/by-name/wo/woff2/package.nix
+++ b/pkgs/by-name/wo/woff2/package.nix
@@ -2,6 +2,7 @@
   brotli,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   fetchFromGitHub,
   lib,
   stdenv,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index 3f20b207094d..300c6a341e72 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -7,6 +7,7 @@
   bison,
   flex,
   pkg-config,
+  autoPatchPcHook,
   libXext,
   libXmu,
   libXpm,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
   dontUseImakeConfigure = true;
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     bison
     flex
     imake
diff --git a/pkgs/by-name/xc/xcb-imdkit/package.nix b/pkgs/by-name/xc/xcb-imdkit/package.nix
index 538b84c1c4bf..46556bbf4efd 100644
--- a/pkgs/by-name/xc/xcb-imdkit/package.nix
+++ b/pkgs/by-name/xc/xcb-imdkit/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   extra-cmake-modules,
   uthash,
   xcbutil,
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
     cmake
     xorgproto
     uthash
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index f1b8f9b472e3..c487ade8ea6b 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -5,6 +5,7 @@
   gnutls,
   libxslt,
   pkg-config,
+  autoPatchPcHook,
   libgcrypt,
   libtool,
   openssl,
@@ -44,7 +45,10 @@ lib.fix (
       "dev"
     ];
 
-    nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [
+      pkg-config
+      autoPatchPcHook
+    ];
 
     buildInputs = [
       libxml2
diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index bd6108e8da5d..701606948858 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pcre,
   pkg-config,
+  autoPatchPcHook,
   protobufc,
   withCrypto ? true,
   openssl,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/by-name/ze/zeromq/package.nix b/pkgs/by-name/ze/zeromq/package.nix
index 845aef375bc5..5460e8edc58d 100644
--- a/pkgs/by-name/ze/zeromq/package.nix
+++ b/pkgs/by-name/ze/zeromq/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   libsodium,
   asciidoc,
   xmlto,
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     asciidoc
     xmlto
   ];
diff --git a/pkgs/by-name/zz/zziplib/package.nix b/pkgs/by-name/zz/zziplib/package.nix
index d37001c0f5ca..5a918d91218b 100644
--- a/pkgs/by-name/zz/zziplib/package.nix
+++ b/pkgs/by-name/zz/zziplib/package.nix
@@ -5,6 +5,7 @@
   cmake,
   perl,
   pkg-config,
+  autoPatchPcHook,
   python3,
   xmlto,
   zip,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     cmake
     perl
     pkg-config
+    autoPatchPcHook
     python3
     xmlto
     zip
diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
index 704d49af1cb0..f09b8c89c5e4 100644
--- a/pkgs/data/themes/adwaita-qt/default.nix
+++ b/pkgs/data/themes/adwaita-qt/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   nix-update-script,
+  autoPatchPcHook,
   cmake,
   ninja,
   qtbase,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     ninja
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 0c5c18277e2a..22c95f0deed4 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   flex,
   bison,
   libxslt,
@@ -77,6 +78,7 @@ let
       nativeBuildInputs =
         [
           pkg-config
+          autoPatchPcHook
           flex
           bison
           libxslt
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 5b2917393637..d04fbb34fad7 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -13,6 +13,7 @@
   m4,
   perl,
   pkg-config,
+  autoPatchPcHook,
   python3,
   python311,
   rust-cbindgen,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       m4
       perl
       pkg-config
+      autoPatchPcHook
       # 91 does not build with python 3.12: ModuleNotFoundError: No module named 'six.moves'
       # 102 does not build with python 3.12: ModuleNotFoundError: No module named 'distutils'
       (if lib.versionOlder version "115" then python311 else python3)
diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index 823e816e03fd..7ee027cbbb6d 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  autoPatchPcHook,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
 }:
@@ -57,7 +58,10 @@ stdenv.mkDerivation rec {
       "-DCMAKE_CXX_STANDARD=${cxxStandard}"
     ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   meta = with lib; {
     description = "Open-source collection of C++ code designed to augment the C++ standard library";
diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
index fb2e5620f430..55528b67605f 100644
--- a/pkgs/development/libraries/abseil-cpp/202301.nix
+++ b/pkgs/development/libraries/abseil-cpp/202301.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  autoPatchPcHook,
   gtest,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
@@ -48,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   buildInputs = [ gtest ];
 
diff --git a/pkgs/development/libraries/abseil-cpp/202401.nix b/pkgs/development/libraries/abseil-cpp/202401.nix
index 8fae381ead3d..504f63a04f36 100644
--- a/pkgs/development/libraries/abseil-cpp/202401.nix
+++ b/pkgs/development/libraries/abseil-cpp/202401.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  autoPatchPcHook,
   gtest,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
@@ -42,7 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   buildInputs = [ gtest ];
 
diff --git a/pkgs/development/libraries/abseil-cpp/202407.nix b/pkgs/development/libraries/abseil-cpp/202407.nix
index fb41be536c8e..eb524fc8dd85 100644
--- a/pkgs/development/libraries/abseil-cpp/202407.nix
+++ b/pkgs/development/libraries/abseil-cpp/202407.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  autoPatchPcHook,
   gtest,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
@@ -49,7 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    autoPatchPcHook
+  ];
 
   buildInputs = [ gtest ];
 
diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 26c5588843c2..3aa4d38fc29d 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -10,6 +10,7 @@
   appstream,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   gettext,
   xmlto,
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       cmake
       gettext
       libxslt
diff --git a/pkgs/development/libraries/atkmm/default.nix b/pkgs/development/libraries/atkmm/default.nix
index 3858fd287adf..cf14dff802c4 100644
--- a/pkgs/development/libraries/atkmm/default.nix
+++ b/pkgs/development/libraries/atkmm/default.nix
@@ -5,6 +5,7 @@
   atk,
   glibmm,
   pkg-config,
+  autoPatchPcHook,
   gnome,
   meson,
   ninja,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     python3
     ninja
diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 312ef4bb39c7..900dbb8de6d3 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -5,6 +5,7 @@
   config,
   stdenv,
   pkg-config,
+  autoPatchPcHook,
   libdaemon,
   dbus,
   libpcap,
@@ -148,6 +149,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     gettext
     glib
     autoreconfHook
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 47ef7a371a72..42389e318151 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  autoPatchPcHook,
   curl,
   openssl,
   zlib,
@@ -83,6 +84,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     curl
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/development/libraries/cairomm/1.16.nix b/pkgs/development/libraries/cairomm/1.16.nix
index 9ffbc38316a3..e386a88eed49 100644
--- a/pkgs/development/libraries/cairomm/1.16.nix
+++ b/pkgs/development/libraries/cairomm/1.16.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   cairo,
   fontconfig,
   libsigcxx30,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/development/libraries/cairomm/default.nix b/pkgs/development/libraries/cairomm/default.nix
index 6c7046a15e53..f89f5e9a6442 100644
--- a/pkgs/development/libraries/cairomm/default.nix
+++ b/pkgs/development/libraries/cairomm/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   lib,
   pkg-config,
+  autoPatchPcHook,
   darwin,
   boost,
   cairo,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index c5dde2033dc3..edd107b4a788 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -5,6 +5,7 @@
   aspell,
   groff,
   pkg-config,
+  autoPatchPcHook,
   glib,
   hunspell,
   hspell,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     groff
+    autoPatchPcHook
     pkg-config
   ];
 
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6b6842189201..02fcc4696172 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -6,6 +6,7 @@
   removeReferencesTo,
   addDriverRunpath,
   pkg-config,
+  autoPatchPcHook,
   perl,
   texinfo,
   texinfo6,
@@ -768,6 +769,7 @@ stdenv.mkDerivation (
         addDriverRunpath
         perl
         pkg-config
+        autoPatchPcHook
         yasm
       ]
       # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 7caccd4a2881..c2ef71f7bb64 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   python3,
   freetype,
   expat,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     gperf
     libxslt
     pkg-config
+    autoPatchPcHook
     python3
   ];
 
diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
index 518f403076cf..7eadd63ba163 100644
--- a/pkgs/development/libraries/gcr/default.nix
+++ b/pkgs/development/libraries/gcr/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   gettext,
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     python3
     ninja
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index 95a8e14497d9..91483f15ff7c 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   python3,
   docutils,
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       python3
       makeWrapper
diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index ab80a9424c23..bd608f5f1bfb 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   vala,
   gi-docgen,
   gobject-introspection,
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     gettext
     meson
     ninja
diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
index cb7054fe3398..b21c63468b72 100644
--- a/pkgs/development/libraries/glibmm/2.68.nix
+++ b/pkgs/development/libraries/glibmm/2.68.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   gnum4,
   glib,
   libsigcxx30,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     pkg-config
+    autoPatchPcHook
     ninja
     gnum4
     glib # for glib-compile-schemas
diff --git a/pkgs/development/libraries/glibmm/default.nix b/pkgs/development/libraries/glibmm/default.nix
index 732c3d77c4e2..e3577fbf953c 100644
--- a/pkgs/development/libraries/glibmm/default.nix
+++ b/pkgs/development/libraries/glibmm/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   gnum4,
   glib,
   libsigcxx,
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     pkg-config
+    autoPatchPcHook
     ninja
     gnum4
     glib # for glib-compile-schemas
diff --git a/pkgs/development/libraries/gmime/2.nix b/pkgs/development/libraries/gmime/2.nix
index 313a2a8f1c51..c541d8b25c08 100644
--- a/pkgs/development/libraries/gmime/2.nix
+++ b/pkgs/development/libraries/gmime/2.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   glib,
   zlib,
   gnupg,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     gobject-introspection
   ];
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
index f21dd724c95e..57f9be659c2b 100644
--- a/pkgs/development/libraries/gmime/3.nix
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   glib,
   zlib,
   gnupg,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
   ];
diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 2e3fdc532059..2750e540f9e2 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   m4,
+  autoPatchPcHook,
   cxx ? !stdenv.hostPlatform.useAndroidPrebuilt && !stdenv.hostPlatform.isWasm,
   buildPackages,
   withStatic ? stdenv.hostPlatform.isStatic,
@@ -43,7 +44,10 @@ let
 
     strictDeps = true;
     depsBuildBuild = [ buildPackages.stdenv.cc ];
-    nativeBuildInputs = [ m4 ];
+    nativeBuildInputs = [
+      m4
+      autoPatchPcHook
+    ];
 
     configureFlags =
       [
diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 1575064fd2dc..baa4ad8cf21b 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -7,6 +7,7 @@
   libtasn1,
   nettle,
   pkg-config,
+  autoPatchPcHook,
   lzip,
   perl,
   gmp,
@@ -160,6 +161,7 @@ stdenv.mkDerivation rec {
     [
       perl
       pkg-config
+      autoPatchPcHook
       texinfo
     ]
     ++ [
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 08673ee1df73..be4eafaf6cf6 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -12,6 +12,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_45,
   pkg-config,
+  autoPatchPcHook,
   libffi,
   python3,
   cctools,
@@ -95,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       flex
       bison
       gtk-doc
diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index a4dccb593338..19ea2909dc1a 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -6,6 +6,7 @@
   libgpg-error,
   gnupg,
   pkg-config,
+  autoPatchPcHook,
   glib,
   pth,
   libassuan,
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     gnupg
     pkg-config
+    autoPatchPcHook
     texinfo
   ];
 
diff --git a/pkgs/development/libraries/gssdp/1.6.nix b/pkgs/development/libraries/gssdp/1.6.nix
index 54eb043b65ed..ad0e8995b1a4 100644
--- a/pkgs/development/libraries/gssdp/1.6.nix
+++ b/pkgs/development/libraries/gssdp/1.6.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   pandoc,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     pandoc
diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
index ff30e8748643..89705ecc854d 100644
--- a/pkgs/development/libraries/gssdp/default.nix
+++ b/pkgs/development/libraries/gssdp/default.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gi-docgen,
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       glib
       python3
     ]
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 673aa28cb8ff..cb80954121b3 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -3,6 +3,7 @@
   fetchurl,
   lib,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   gettext,
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       gettext
       orc
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index ad189e8892af..60c12719cf09 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -4,6 +4,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   bison,
   flex,
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       gettext
       bison
       flex
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 87b638ad76a4..180693dd5722 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -22,6 +22,7 @@
   pango,
   perl,
   pkg-config,
+  autoPatchPcHook,
   replaceVars,
   testers,
   AppKit,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
     perl
     pkg-config
+    autoPatchPcHook
   ];
 
   patches =
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 60e403d580e2..b2bb5a4e18a0 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   gettext,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
@@ -110,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       sassc
       gdk-pixbuf
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 7277fb1ca2c2..5516ca37663b 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -6,6 +6,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   docutils,
   gettext,
   graphene,
@@ -111,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       python3
       sassc
       gi-docgen
diff --git a/pkgs/development/libraries/gtkmm/2.x.nix b/pkgs/development/libraries/gtkmm/2.x.nix
index 02da63e96792..ae3ad33ec0e1 100644
--- a/pkgs/development/libraries/gtkmm/2.x.nix
+++ b/pkgs/development/libraries/gtkmm/2.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   gtk2,
   glibmm,
   cairomm,
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   propagatedBuildInputs = [
     glibmm
diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
index b3dcf101f559..263732fe0d67 100644
--- a/pkgs/development/libraries/gtkmm/3.x.nix
+++ b/pkgs/development/libraries/gtkmm/3.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   python3,
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     python3
diff --git a/pkgs/development/libraries/gtkmm/4.x.nix b/pkgs/development/libraries/gtkmm/4.x.nix
index 75a54e47625d..0a7954d3ab6c 100644
--- a/pkgs/development/libraries/gtkmm/4.x.nix
+++ b/pkgs/development/libraries/gtkmm/4.x.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   python3,
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     meson
     ninja
     python3
diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
index 8cbe314e7d32..854820161998 100644
--- a/pkgs/development/libraries/gupnp/1.6.nix
+++ b/pkgs/development/libraries/gupnp/1.6.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gi-docgen,
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     gi-docgen
diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
index 52e09d2c916e..254750f6b867 100644
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gtk-doc,
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     gtk-doc
diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 243ebdae7351..8cfcd62591f1 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   glib,
   freetype,
   libintl,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     libintl
     pkg-config
+    autoPatchPcHook
     python3
     glib
     gtk-doc
diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index a7c528336a9b..f45ecb469076 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   fetchpatch,
+  autoPatchPcHook,
   fixDarwinDylibNames,
   testers,
   buildPackages,
@@ -16,6 +17,7 @@ let
       lib
       buildPackages
       fetchurl
+      autoPatchPcHook
       fixDarwinDylibNames
       testers
       updateAutotoolsGnuConfigScriptsHook
diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index c90a2959644c..775191908489 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -3,6 +3,7 @@
   lib,
   buildPackages,
   fetchurl,
+  autoPatchPcHook,
   fixDarwinDylibNames,
   testers,
   updateAutotoolsGnuConfigScriptsHook,
@@ -100,7 +101,10 @@ let
     outputBin = "dev";
 
     nativeBuildInputs =
-      [ updateAutotoolsGnuConfigScriptsHook ]
+      [
+        updateAutotoolsGnuConfigScriptsHook
+        autoPatchPcHook
+      ]
       ++
       # FIXME: This fixes dylib references in the dylibs themselves, but
       # not in the programs in $out/bin.
diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
index ef74b9c5cc27..51f01c63a07c 100644
--- a/pkgs/development/libraries/kdb/default.nix
+++ b/pkgs/development/libraries/kdb/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   fetchpatch,
+  autoPatchPcHook,
   extra-cmake-modules,
   qtbase,
   kcoreaddons,
@@ -36,6 +37,7 @@ mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    autoPatchPcHook
     extra-cmake-modules
     qttools
   ];
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 7a4df60f0ae5..ce5864542dca 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -9,6 +9,8 @@
   openssl,
   perl,
   pkg-config,
+  patchPcFiles ? true,
+  autoPatchPcHook,
 
   # for passthru.tests
   bind,
@@ -82,7 +84,8 @@ stdenv.mkDerivation rec {
       pkg-config
     ]
     # Provides the mig command used by the build scripts
-    ++ lib.optional stdenv.hostPlatform.isDarwin bootstrap_cmds;
+    ++ lib.optional stdenv.hostPlatform.isDarwin bootstrap_cmds
+    ++ lib.optional patchPcFiles autoPatchPcHook;
 
   buildInputs =
     [ openssl ]
diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 42d7be0c068c..91fdaad11c5c 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   sassc,
   vala,
   gobject-introspection,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     sassc
     vala
     gobject-introspection
diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
index 4771aee34807..f08ee363315c 100644
--- a/pkgs/development/libraries/libbluray/default.nix
+++ b/pkgs/development/libraries/libbluray/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   fontconfig,
   autoreconfHook,
   DiskArbitration,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       autoreconfHook
     ]
     ++ lib.optionals withJava [
diff --git a/pkgs/development/libraries/libcanberra/default.nix b/pkgs/development/libraries/libcanberra/default.nix
index cdbe126abc48..5a95da82bf16 100644
--- a/pkgs/development/libraries/libcanberra/default.nix
+++ b/pkgs/development/libraries/libcanberra/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   libtool,
   gtk2-x11,
   gtk3-x11,
@@ -35,7 +36,10 @@ stdenv.mkDerivation rec {
   ];
 
   strictDeps = true;
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs =
     [
       libpulseaudio
diff --git a/pkgs/development/libraries/libcdr/default.nix b/pkgs/development/libraries/libcdr/default.nix
index eca26ecfd7ea..179c22735f17 100644
--- a/pkgs/development/libraries/libcdr/default.nix
+++ b/pkgs/development/libraries/libcdr/default.nix
@@ -6,6 +6,7 @@
   libwpd,
   lcms,
   pkg-config,
+  autoPatchPcHook,
   librevenge,
   icu,
   boost,
@@ -35,7 +36,10 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/libdvdnav/4.2.1.nix b/pkgs/development/libraries/libdvdnav/4.2.1.nix
index 6b72938f7811..865d9d640d40 100644
--- a/pkgs/development/libraries/libdvdnav/4.2.1.nix
+++ b/pkgs/development/libraries/libdvdnav/4.2.1.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libdvdread,
 }:
 
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
     sha256 = "7fca272ecc3241b6de41bbbf7ac9a303ba25cb9e0c82aa23901d3104887f2372";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [ libdvdread ];
 
   # The upstream supports two configuration workflow:
diff --git a/pkgs/development/libraries/libdvdnav/default.nix b/pkgs/development/libraries/libdvdnav/default.nix
index 4b216465a539..920b92f1b6e4 100644
--- a/pkgs/development/libraries/libdvdnav/default.nix
+++ b/pkgs/development/libraries/libdvdnav/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libdvdread,
 }:
 
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [ libdvdread ];
 
   meta = {
diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 142d768acd68..931a31d659b7 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   utilmacros,
   python3,
   libGL,
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     utilmacros
     python3
   ];
diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
index 71cb12e6afd8..d9f7a0bb450e 100644
--- a/pkgs/development/libraries/libgit2/default.nix
+++ b/pkgs/development/libraries/libgit2/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   python3,
   zlib,
   libssh2,
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     python3
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/development/libraries/libhandy/0.x.nix b/pkgs/development/libraries/libhandy/0.x.nix
index 9df815ce2e6c..f199b83f27f2 100644
--- a/pkgs/development/libraries/libhandy/0.x.nix
+++ b/pkgs/development/libraries/libhandy/0.x.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gtk-doc,
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     vala
     libxml2
diff --git a/pkgs/development/libraries/libhandy/default.nix b/pkgs/development/libraries/libhandy/default.nix
index 9853dcbd3ff7..f85f1f0d112e 100644
--- a/pkgs/development/libraries/libhandy/default.nix
+++ b/pkgs/development/libraries/libhandy/default.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   vala,
   gi-docgen,
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       vala
     ]
     ++ lib.optionals enableGlade [
diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
index 416ebdb1e21a..b0f0c787cb68 100644
--- a/pkgs/development/libraries/libimobiledevice/default.nix
+++ b/pkgs/development/libraries/libimobiledevice/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   openssl,
   libgcrypt,
   libplist,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   propagatedBuildInputs =
diff --git a/pkgs/development/libraries/libliftoff/generic.nix b/pkgs/development/libraries/libliftoff/generic.nix
index e2998ee8f39c..a0f674ebb53f 100644
--- a/pkgs/development/libraries/libliftoff/generic.nix
+++ b/pkgs/development/libraries/libliftoff/generic.nix
@@ -3,6 +3,7 @@
   stdenv,
   meson,
   pkg-config,
+  autoPatchPcHook,
   ninja,
   libdrm,
   version,
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     pkg-config
+    autoPatchPcHook
     ninja
   ];
 
diff --git a/pkgs/development/libraries/liblqr-1/default.nix b/pkgs/development/libraries/liblqr-1/default.nix
index 3062a91186cc..8eb45858a858 100644
--- a/pkgs/development/libraries/liblqr-1/default.nix
+++ b/pkgs/development/libraries/liblqr-1/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   glib,
   Carbon,
   AppKit,
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "10mrl5k3l2hxjhz4w93n50xwywp6y890rw2vsjcgai8627x5f1df";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     Carbon
     AppKit
diff --git a/pkgs/development/libraries/libmicrohttpd/generic.nix b/pkgs/development/libraries/libmicrohttpd/generic.nix
index 4ceb9afe9265..36ed36ef8bb8 100644
--- a/pkgs/development/libraries/libmicrohttpd/generic.nix
+++ b/pkgs/development/libraries/libmicrohttpd/generic.nix
@@ -5,6 +5,7 @@
   curl,
   gnutls,
   pkg-config,
+  autoPatchPcHook,
   libiconv,
   libintl,
   version,
@@ -22,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     "devdoc"
     "info"
   ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     libgcrypt
     curl
diff --git a/pkgs/development/libraries/libpng/12.nix b/pkgs/development/libraries/libpng/12.nix
index 30821ba1b608..c167419f75ee 100644
--- a/pkgs/development/libraries/libpng/12.nix
+++ b/pkgs/development/libraries/libpng/12.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchPcHook,
   zlib,
   testers,
 }:
@@ -27,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeBuildInputs = [
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ zlib ];
 
   configureFlags = [ "--enable-static" ];
diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index 42846a114cb5..e9b83c4ce0e0 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  autoPatchPcHook,
   fetchurl,
   zlib,
   apngSupport ? true,
@@ -40,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   outputBin = "dev";
 
+  nativeBuildInputs = [
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ zlib ];
 
   doCheck = true;
diff --git a/pkgs/development/libraries/librdf/rasqal.nix b/pkgs/development/libraries/librdf/rasqal.nix
index f8af85bfb50e..5bc885ba03cb 100644
--- a/pkgs/development/libraries/librdf/rasqal.nix
+++ b/pkgs/development/libraries/librdf/rasqal.nix
@@ -5,6 +5,7 @@
   librdf_raptor2,
   gmp,
   pkg-config,
+  autoPatchPcHook,
   pcre,
   libxml2,
   perl,
@@ -19,7 +20,10 @@ stdenv.mkDerivation rec {
     sha256 = "0z6rrwn4jsagvarg8d5zf0j352kjgi33py39jqd29gbhcnncj939";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   buildInputs = [
     gmp
diff --git a/pkgs/development/libraries/librdf/redland.nix b/pkgs/development/libraries/librdf/redland.nix
index 3391a8cf6ee6..3c80d6bd56fa 100644
--- a/pkgs/development/libraries/librdf/redland.nix
+++ b/pkgs/development/libraries/librdf/redland.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   openssl,
   libxslt,
   perl,
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     perl
     pkg-config
+    autoPatchPcHook
   ] ++ lib.optional withPostgresql libpq.pg_config;
 
   buildInputs =
diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 9e0492c802b3..fa40edf5bfd1 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -3,6 +3,7 @@
   fetchurl,
   lib,
   cmake,
+  autoPatchPcHook,
   cacert,
   fetchpatch,
   buildShared ? !stdenv.hostPlatform.isStatic,
@@ -27,7 +28,10 @@ let
         inherit hash;
       };
 
-      nativeBuildInputs = [ cmake ];
+      nativeBuildInputs = [
+        cmake
+        autoPatchPcHook
+      ];
 
       cmakeFlags = [
         "-DENABLE_NC=ON"
diff --git a/pkgs/development/libraries/librest/1.0.nix b/pkgs/development/libraries/librest/1.0.nix
index 4024ecd8a884..946a4ebd0efb 100644
--- a/pkgs/development/libraries/librest/1.0.nix
+++ b/pkgs/development/libraries/librest/1.0.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gi-docgen,
   glib,
   json-glib,
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gi-docgen
     gobject-introspection
   ];
diff --git a/pkgs/development/libraries/librest/default.nix b/pkgs/development/libraries/librest/default.nix
index 4bbceccda505..8190118ee490 100644
--- a/pkgs/development/libraries/librest/default.nix
+++ b/pkgs/development/libraries/librest/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   glib,
   libsoup_2_4,
   libxml2,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       gobject-introspection
     ]
     ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index cc3931abc499..89498e06d823 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   glib,
@@ -110,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       installShellFiles
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       rustc
diff --git a/pkgs/development/libraries/libsndfile/default.nix b/pkgs/development/libraries/libsndfile/default.nix
index 0c91b3e13d8b..aa5999b5ffcc 100644
--- a/pkgs/development/libraries/libsndfile/default.nix
+++ b/pkgs/development/libraries/libsndfile/default.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   autogen,
   pkg-config,
+  autoPatchPcHook,
   python3,
   flac,
   lame,
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     autogen
     pkg-config
+    autoPatchPcHook
     python3
   ];
   buildInputs =
diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 7ab96d085c36..e909033be3f3 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -6,6 +6,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gnome,
   libsysprof-capture,
   sqlite,
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       glib
       python3
     ]
diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index 79c7f75ef031..7875299f0c49 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -8,6 +8,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gnome,
   libsysprof-capture,
   gobject-introspection,
@@ -73,6 +74,7 @@ stdenv.mkDerivation rec {
       meson
       ninja
       pkg-config
+      autoPatchPcHook
       glib
     ]
     ++ lib.optionals withIntrospection [
diff --git a/pkgs/development/libraries/libusb-compat/0.1.nix b/pkgs/development/libraries/libusb-compat/0.1.nix
index 904848cf78fb..df95969bbf82 100644
--- a/pkgs/development/libraries/libusb-compat/0.1.nix
+++ b/pkgs/development/libraries/libusb-compat/0.1.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   libusb1,
 }:
 
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ libusb1 ];
diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index 05680090878a..03c80da9f2b2 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   libX11,
   pkg-config,
+  autoPatchPcHook,
   libXext,
   libdrm,
   libXfixes,
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     wayland-scanner
   ];
 
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 9fd523a70610..ee0b19d3db41 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   pkg-config,
+  autoPatchPcHook,
   ninja,
   wayland-scanner,
   libdrm,
@@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     pkg-config
+    autoPatchPcHook
     ninja
   ] ++ lib.optional (!minimal) wayland-scanner;
 
diff --git a/pkgs/development/libraries/libwpd/0.8.nix b/pkgs/development/libraries/libwpd/0.8.nix
index 5c5e7307192b..85f6c841b124 100644
--- a/pkgs/development/libraries/libwpd/0.8.nix
+++ b/pkgs/development/libraries/libwpd/0.8.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   glib,
   libgsf,
   libxml2,
@@ -28,6 +29,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     bzip2
   ];
 
diff --git a/pkgs/development/libraries/libwpd/default.nix b/pkgs/development/libraries/libwpd/default.nix
index 4ed68e09b4a7..e0c4a6831354 100644
--- a/pkgs/development/libraries/libwpd/default.nix
+++ b/pkgs/development/libraries/libwpd/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   zlib,
   pkg-config,
+  autoPatchPcHook,
   glib,
   libgsf,
   libxml2,
@@ -31,7 +32,10 @@ stdenv.mkDerivation rec {
     boost
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   meta = with lib; {
     description = "Library for importing and exporting WordPerfect documents";
diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index c40631e78b9a..b9b4068bae0b 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libxml2,
   glibmm,
   perl,
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     perl
   ];
 
diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index eed74e3b8e3f..df0dcb3bb1f4 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   autoreconfHook,
   libxml2,
   findXMLCatalogs,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
 
diff --git a/pkgs/development/libraries/malcontent/ui.nix b/pkgs/development/libraries/malcontent/ui.nix
index 66e470de4403..08de7ef31132 100644
--- a/pkgs/development/libraries/malcontent/ui.nix
+++ b/pkgs/development/libraries/malcontent/ui.nix
@@ -4,6 +4,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   gobject-introspection,
   itstool,
   wrapGAppsHook4,
@@ -43,6 +44,7 @@ stdenv.mkDerivation {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     gobject-introspection
     itstool
     desktop-file-utils
diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index 0b5082fe96f8..1e76dd56b919 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -8,6 +8,7 @@
 
   cmake,
   ninja,
+  autoPatchPcHook,
   perl, # Project uses Perl for scripting and testing
   python3,
 
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     ninja
+    autoPatchPcHook
     perl
     python3
   ];
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index df558034c7e0..ff848e9231ed 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -6,6 +6,7 @@
   updateAutotoolsGnuConfigScriptsHook,
   ncurses,
   pkg-config,
+  autoPatchPcHook,
   abiVersion ? "6",
   enableStatic ? stdenv.hostPlatform.isStatic,
   withCxx ? !stdenv.hostPlatform.useAndroidPrebuilt,
@@ -106,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       updateAutotoolsGnuConfigScriptsHook
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       # for `tic`, build already depends on for build `cc` so it's weird the build doesn't just build `tic`.
diff --git a/pkgs/development/libraries/nettle/generic.nix b/pkgs/development/libraries/nettle/generic.nix
index 2ce64e94121f..d077c8baf55e 100644
--- a/pkgs/development/libraries/nettle/generic.nix
+++ b/pkgs/development/libraries/nettle/generic.nix
@@ -4,7 +4,7 @@
   buildPackages,
   gmp,
   gnum4,
-
+  autoPatchPcHook,
   # Version specific args
   version,
   src,
@@ -22,7 +22,10 @@ stdenv.mkDerivation {
   outputBin = "dev";
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ gnum4 ];
+  nativeBuildInputs = [
+    gnum4
+    autoPatchPcHook
+  ];
   propagatedBuildInputs = [ gmp ];
 
   configureFlags =
diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 22393aa606be..deb48385901d 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -9,6 +9,7 @@
   zlib,
   sqlite,
   ninja,
+  autoPatchPcHook,
   cctools,
   fixDarwinDylibNames,
   buildPackages,
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     [
       perl
       ninja
+      autoPatchPcHook
       (buildPackages.python3.withPackages (ps: with ps; [ gyp ]))
       installShellFiles
     ]
diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
index f2e7309b09ed..42d96ab8f405 100644
--- a/pkgs/development/libraries/nuspell/default.nix
+++ b/pkgs/development/libraries/nuspell/default.nix
@@ -5,6 +5,7 @@
   cmake,
   pandoc,
   pkg-config,
+  autoPatchPcHook,
   icu,
   catch2_3,
 }:
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
     cmake
     pandoc
     pkg-config
+    autoPatchPcHook
   ];
   buildInputs = [ catch2_3 ];
   propagatedBuildInputs = [ icu ];
diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index dff5ba112bca..461def055bb9 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -6,6 +6,7 @@
   imath,
   libdeflate,
   pkg-config,
+  autoPatchPcHook,
   libjxl,
   pkgsCross,
 }:
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
   propagatedBuildInputs = [
     imath
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 3fb0961c6d38..205c4d9759ca 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -7,6 +7,8 @@
   coreutils,
   writeShellScript,
   makeBinaryWrapper,
+  patchPcFiles ? true,
+  autoPatchPcHook,
   withCryptodev ? false,
   cryptodev,
   withZlib ? false,
@@ -103,7 +105,8 @@ let
       nativeBuildInputs =
         lib.optional (!stdenv.hostPlatform.isWindows) makeBinaryWrapper
         ++ [ perl ]
-        ++ lib.optionals static [ removeReferencesTo ];
+        ++ lib.optionals static [ removeReferencesTo ]
+        ++ lib.optional patchPcFiles autoPatchPcHook;
       buildInputs = lib.optional withCryptodev cryptodev ++ lib.optional withZlib zlib;
 
       # TODO(@Ericson2314): Improve with mass rebuild
diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index aebce7dc1210..5a8ab6bc020e 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   cairo,
   harfbuzz,
   libintl,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       glib # for glib-mkenum
       pkg-config
+      autoPatchPcHook
       python3
       docutils # for rst2man, rst2html5
     ]
diff --git a/pkgs/development/libraries/pangomm/2.42.nix b/pkgs/development/libraries/pangomm/2.42.nix
index e855aeb3659b..fd66f9664bde 100644
--- a/pkgs/development/libraries/pangomm/2.42.nix
+++ b/pkgs/development/libraries/pangomm/2.42.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   python3,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       python3
diff --git a/pkgs/development/libraries/pangomm/2.48.nix b/pkgs/development/libraries/pangomm/2.48.nix
index 79d65cfab329..a43412404ef4 100644
--- a/pkgs/development/libraries/pangomm/2.48.nix
+++ b/pkgs/development/libraries/pangomm/2.48.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   python3,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       python3
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 9504a5ba9d19..7cca4a0e36f5 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   meson,
   ninja,
   python3,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       python3
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 7a49561e7a4f..d0410701b2c8 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   updateAutotoolsGnuConfigScriptsHook,
+  autoPatchPcHook,
   pcre,
   windows ? null,
   # Disable jit on Apple Silicon, https://github.com/zherczeg/sljit/issues/51
@@ -62,7 +63,10 @@ stdenv.mkDerivation rec {
 
   # necessary to build on FreeBSD native pending inclusion of
   # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoPatchPcHook
+  ];
 
   preCheck = ''
     patchShebangs RunGrepTest
diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 3667510d9a10..1a5553f41823 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchPcHook,
   updateAutotoolsGnuConfigScriptsHook,
   withJitSealloc ? true,
 }:
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-008C4RPPcZOh6/J3DTrFJwiNSF1OBH7RDl0hfG713pY=";
   };
 
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoPatchPcHook
+  ];
 
   configureFlags =
     [
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index efa365f517ff..498926a03444 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -13,6 +13,7 @@
   systemd,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, # enableSystemd=false maintained by maintainers.qyliss.
   pkg-config,
+  autoPatchPcHook,
   docutils,
   doxygen,
   graphviz,
@@ -116,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
     python3
     glib
   ];
diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index d3f60a42cf7e..93b626bc3f44 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -6,6 +6,7 @@
   # base build deps
   meson,
   pkg-config,
+  autoPatchPcHook,
   ninja,
   # docs build deps
   python3,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     [
       meson
       pkg-config
+      autoPatchPcHook
       ninja
     ]
     ++ lib.optionals enableDocs [
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 424dd1d60859..4fd830d87f24 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -19,6 +19,7 @@
   ninja,
   openjpeg,
   pkg-config,
+  autoPatchPcHook,
   python3,
   zlib,
   withData ? true,
@@ -96,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       cmake
       ninja
       pkg-config
+      autoPatchPcHook
       python3
     ]
     ++ lib.optionals (!minimal) [
diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index e0094c852165..a59632bb0c52 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -9,6 +9,7 @@
   cmake,
   fetchFromGitHub,
   fetchpatch,
+  autoPatchPcHook,
   gtest,
   zlib,
   version,
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    autoPatchPcHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index 0412c725079c..bfd1943f460b 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -5,6 +5,7 @@
   cmake,
   openssl,
   pkg-config,
+  autoPatchPcHook,
   qtbase,
   qt5compat ? null,
 }:
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 6e695551b528..37f2890ff798 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -14,6 +14,7 @@
   lndir,
   perl,
   pkg-config,
+  autoPatchPcHook,
   python3,
   which,
   # darwin support
@@ -172,6 +173,7 @@ stdenv.mkDerivation (
           lndir
           perl
           pkg-config
+          autoPatchPcHook
           which
         ]
         ++ lib.optionals (mysqlSupport) [ libmysqlclient ]
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 9329008e29a6..9862b8318dc4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -9,6 +9,7 @@
   lndir,
   perl,
   pkg-config,
+  autoPatchPcHook,
   which,
   cmake,
   ninja,
@@ -180,6 +181,7 @@ stdenv.mkDerivation rec {
     lndir
     perl
     pkg-config
+    autoPatchPcHook
     which
     cmake
     xmlstarlet
diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
index 273f8fdd7543..956c4d4089bc 100644
--- a/pkgs/development/libraries/readline/7.0.nix
+++ b/pkgs/development/libraries/readline/7.0.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   ncurses,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
   ];
 
   strictDeps = true;
+  nativeBuildInputs = [ autoPatchPcHook ];
   propagatedBuildInputs = [ ncurses ];
 
   patchFlags = [ "-p0" ];
diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index b7663a066ee6..dcc18a9ad65f 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchpatch,
   fetchurl,
+  autoPatchPcHook,
   updateAutotoolsGnuConfigScriptsHook,
   ncurses,
   termcap,
@@ -28,7 +29,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   propagatedBuildInputs = [ curses-library ];
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoPatchPcHook
+  ];
 
   patchFlags = [ "-p0" ];
 
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index f5331c6fdaa1..66ca01361fc7 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -3,6 +3,7 @@
   lib,
   src,
   pkg-config,
+  autoPatchPcHook,
   tcl,
   libXft,
   zip,
@@ -67,6 +68,7 @@ tcl.mkTclDerivation {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
     ]
     ++ lib.optionals (lib.versionAtLeast tcl.version "9.0") [
       # Only used to detect the presence of zlib. Could be replaced with a stub.
diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index b8b68919c807..c8ce3ee0c4e8 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   autoconf-archive,
   pkg-config,
+  autoPatchPcHook,
   doxygen,
   perl,
   openssl,
@@ -50,6 +51,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     autoconf-archive
     pkg-config
+    autoPatchPcHook
     doxygen
     perl
   ];
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 518fd31e2ffa..2a41da7b9fa9 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   meson,
   pkg-config,
+  autoPatchPcHook,
   ninja,
   wayland-scanner,
   withTests ? stdenv.hostPlatform.isLinux,
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       meson
       pkg-config
+      autoPatchPcHook
       ninja
       wayland-scanner
     ]
diff --git a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
index 6647f4250444..24767e40edbc 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
@@ -6,6 +6,7 @@
   darwin,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index a7ed8c8ea0a2..263a2a0bab58 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -8,6 +8,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index a42a60d002a3..e1caf3bc702b 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  autoPatchPcHook,
   wayland-scanner,
   libGL,
   wayland,
@@ -68,6 +69,7 @@ let
         meson
         ninja
         pkg-config
+        autoPatchPcHook
         wayland-scanner
         glslang
         hwdata
diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index 12f0246f8401..716d040fec52 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -10,6 +10,7 @@
   meson,
   meson-python,
   pkg-config,
+  autoPatchPcHook,
 
   # native dependencies
   dbus,
@@ -56,6 +57,7 @@ lib.fix (
       meson
       meson-python
       pkg-config
+      autoPatchPcHook
     ];
 
     buildInputs = [
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 883a879d3b1f..137f99540e20 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -7,6 +7,7 @@
   buildPythonPackage,
   pytestCheckHook,
   pkg-config,
+  autoPatchPcHook,
   cairo,
   libxcrypt,
   python,
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     meson
     ninja
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs = [ cairo ] ++ lib.optionals (pythonOlder "3.9") [ libxcrypt ];
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 88dfb1e1abb3..a27d5ffc75f7 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -4,6 +4,7 @@
   fetchurl,
   buildPythonPackage,
   pkg-config,
+  autoPatchPcHook,
   glib,
   gobject-introspection,
   pycairo,
@@ -34,7 +35,10 @@ buildPythonPackage rec {
     hash = "sha256-jYNudbWogdRX7hYiyuSjK826KKC6ViGTrbO7tHJHIhI=";
   };
 
-  depsBuildBuild = [ pkg-config ];
+  depsBuildBuild = [
+    pkg-config
+    autoPatchPcHook
+  ];
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/development/python2-modules/pygobject/default.nix b/pkgs/development/python2-modules/pygobject/default.nix
index 01920854cb04..604eb799f2a7 100644
--- a/pkgs/development/python2-modules/pygobject/default.nix
+++ b/pkgs/development/python2-modules/pygobject/default.nix
@@ -6,6 +6,7 @@
   python,
   buildPythonPackage,
   pkg-config,
+  autoPatchPcHook,
   glib,
   isPy3k,
   pythonAtLeast,
@@ -38,7 +39,10 @@ buildPythonPackage rec {
 
   configureFlags = [ "--disable-introspection" ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [ glib ];
 
   # in a "normal" setup, pygobject and pygtk are installed into the
diff --git a/pkgs/development/tools/misc/lttng-ust/generic.nix b/pkgs/development/tools/misc/lttng-ust/generic.nix
index 6125bfb7dbbe..5d31a014cc8b 100644
--- a/pkgs/development/tools/misc/lttng-ust/generic.nix
+++ b/pkgs/development/tools/misc/lttng-ust/generic.nix
@@ -5,6 +5,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   liburcu,
   numactl,
   python3,
@@ -37,7 +38,10 @@ stdenv.mkDerivation rec {
     "devdoc"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     numactl
     python3
diff --git a/pkgs/kde/frameworks/attica/default.nix b/pkgs/kde/frameworks/attica/default.nix
index c2d8a5315778..9afe4ea78f72 100644
--- a/pkgs/kde/frameworks/attica/default.nix
+++ b/pkgs/kde/frameworks/attica/default.nix
@@ -1,4 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  autoPatchPcHook,
+}:
 mkKdeDerivation {
   pname = "attica";
+
+  extraNativeBuildInputs = [ autoPatchPcHook ];
 }
diff --git a/pkgs/kde/frameworks/kguiaddons/default.nix b/pkgs/kde/frameworks/kguiaddons/default.nix
index e4cf58bbb36f..6c3ca3d08534 100644
--- a/pkgs/kde/frameworks/kguiaddons/default.nix
+++ b/pkgs/kde/frameworks/kguiaddons/default.nix
@@ -2,11 +2,15 @@
   mkKdeDerivation,
   qtwayland,
   pkg-config,
+  autoPatchPcHook,
 }:
 mkKdeDerivation {
   pname = "kguiaddons";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   extraBuildInputs = [ qtwayland ];
   meta.mainProgram = "kde-geo-uri-handler";
 }
diff --git a/pkgs/kde/frameworks/kwindowsystem/default.nix b/pkgs/kde/frameworks/kwindowsystem/default.nix
index 5ae167b1cc9a..c6d49f6008c4 100644
--- a/pkgs/kde/frameworks/kwindowsystem/default.nix
+++ b/pkgs/kde/frameworks/kwindowsystem/default.nix
@@ -4,6 +4,7 @@
   qtdeclarative,
   qtwayland,
   pkg-config,
+  autoPatchPcHook,
 }:
 mkKdeDerivation {
   pname = "kwindowsystem";
@@ -11,6 +12,7 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     qttools
     pkg-config
+    autoPatchPcHook
   ];
   extraBuildInputs = [
     qtdeclarative
diff --git a/pkgs/kde/misc/polkit-qt-1/default.nix b/pkgs/kde/misc/polkit-qt-1/default.nix
index 78ce60455d09..4346542025e3 100644
--- a/pkgs/kde/misc/polkit-qt-1/default.nix
+++ b/pkgs/kde/misc/polkit-qt-1/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   polkit,
   glib,
 }:
@@ -17,7 +18,10 @@ mkKdeDerivation rec {
 
   patches = [ ./full-paths.patch ];
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   extraBuildInputs = [
     glib
     polkit
diff --git a/pkgs/kde/plasma/kwayland/default.nix b/pkgs/kde/plasma/kwayland/default.nix
index f456e94dc3c6..3738dd1c1f78 100644
--- a/pkgs/kde/plasma/kwayland/default.nix
+++ b/pkgs/kde/plasma/kwayland/default.nix
@@ -1,11 +1,15 @@
 {
   mkKdeDerivation,
   pkg-config,
+  autoPatchPcHook,
   qtwayland,
 }:
 mkKdeDerivation {
   pname = "kwayland";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   extraBuildInputs = [ qtwayland ];
 }
diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
index 277c5c85ac26..81970265cb25 100644
--- a/pkgs/misc/apulse/pressureaudio.nix
+++ b/pkgs/misc/apulse/pressureaudio.nix
@@ -1,8 +1,10 @@
 {
   stdenv,
   apulse,
+  glib,
   libpulseaudio,
   pkg-config,
+  autoPatchPcHook,
   intltool,
 }:
 
@@ -14,8 +16,10 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     intltool
   ];
+  buildInputs = [ glib ];
 
   dontConfigure = true;
   dontBuild = true;
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index e4d3b4c71dcd..eeb765f63e3c 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   removeReferencesTo,
   zlib,
   libjpeg,
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     removeReferencesTo
   ];
 
diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index b0737e3e8d6a..d1cd8cb79ed9 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   pruneLibtoolFiles,
   flex,
   bison,
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     pruneLibtoolFiles
     flex
     bison
diff --git a/pkgs/os-specific/linux/libbpf/0.x.nix b/pkgs/os-specific/linux/libbpf/0.x.nix
index 603fded29262..b91505954a51 100644
--- a/pkgs/os-specific/linux/libbpf/0.x.nix
+++ b/pkgs/os-specific/linux/libbpf/0.x.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   elfutils,
   pkg-config,
+  autoPatchPcHook,
   stdenv,
   zlib,
   lib,
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-J5cUvfUYc+uLdkFa2jx/2bqBoZg/eSzc6SWlgKqcfIc=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs = [
     elfutils
     zlib
diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 9da06cc09236..ad47cd0ea34d 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -5,6 +5,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   coreutils,
   libuuid,
   libaio,
@@ -46,7 +47,10 @@ stdenv.mkDerivation rec {
     inherit hash;
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchPcHook
+  ];
   buildInputs =
     [
       libaio
diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
index c3eac48f118f..71e75d42ef3a 100644
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ b/pkgs/os-specific/linux/udisks/2-default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   replaceVars,
   pkg-config,
+  autoPatchPcHook,
   gnused,
   autoreconfHook,
   gtk-doc,
@@ -88,6 +89,7 @@ stdenv.mkDerivation rec {
     which
     gobject-introspection
     pkg-config
+    autoPatchPcHook
     gtk-doc
     libxslt
     docbook_xml_dtd_412
diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index 293af1492198..497b2530ecba 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   perl,
   argp-standalone,
   libjpeg,
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     perl
   ] ++ lib.optional withQt wrapQtAppsHook;
 
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 4ca3038d410d..43c7ddc1e39b 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  autoPatchPcHook,
   libsndfile,
   libtool,
   makeWrapper,
@@ -108,6 +109,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       pkg-config
+      autoPatchPcHook
       meson
       ninja
       makeWrapper
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 10946a0803d4..b8df25dd6916 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -6,6 +6,7 @@
   fetchpatch,
   wafHook,
   pkg-config,
+  autoPatchPcHook,
   bison,
   flex,
   perl,
@@ -111,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.python
       wafHook
       pkg-config
+      autoPatchPcHook
       bison
       flex
       perl
diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index cf31421ba41d..8cb94c9fd0bc 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -15,6 +15,7 @@
   makeWrapper,
   perl,
   pkg-config,
+  autoPatchPcHook,
 
   # passthru / meta
   postgresql,
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     perl
     pkg-config
+    autoPatchPcHook
   ];
 
   # causes random build failures
diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 325c1a7e6b3b..93e5ed9890d6 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   extra-cmake-modules,
   wayland-scanner,
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     pkg-config
+    autoPatchPcHook
     wayland-scanner
     gettext
   ];
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 8e2f0bfbbc80..3b1c75db7568 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -7,6 +7,7 @@
   gettext,
   makeWrapper,
   pkg-config,
+  autoPatchPcHook,
   vala,
   wrapGAppsHook3,
   dbus,
@@ -142,6 +143,7 @@ stdenv.mkDerivation rec {
     gettext
     makeWrapper
     pkg-config
+    autoPatchPcHook
     python3BuildEnv
     vala
     wrapGAppsHook3
diff --git a/pkgs/tools/inputmethods/m17n-lib/default.nix b/pkgs/tools/inputmethods/m17n-lib/default.nix
index f40be071b0b9..a671044839ea 100644
--- a/pkgs/tools/inputmethods/m17n-lib/default.nix
+++ b/pkgs/tools/inputmethods/m17n-lib/default.nix
@@ -5,6 +5,7 @@
   m17n_db,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
 }:
 stdenv.mkDerivation rec {
   pname = "m17n-lib";
@@ -21,6 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
     # requires m17n-db tool at build time
     m17n_db
   ];
diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
index 92dc9f5d0683..fffabe5557cc 100644
--- a/pkgs/tools/inputmethods/m17n-lib/otf.nix
+++ b/pkgs/tools/inputmethods/m17n-lib/otf.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   pkg-config,
+  autoPatchPcHook,
   autoreconfHook,
   xorg,
   freetype,
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
 
diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 93414bacae42..f17ce8f5e2e0 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -5,6 +5,7 @@
   replaceVars,
   gettext,
   pkg-config,
+  autoPatchPcHook,
   dbus,
   gitUpdater,
   libuuid,
@@ -174,6 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       gettext
       pkg-config
+      autoPatchPcHook
       vala
       gobject-introspection
       perl
diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
index 1c432ee7493d..a1a79aa29b9c 100644
--- a/pkgs/tools/networking/openconnect/common.nix
+++ b/pkgs/tools/networking/openconnect/common.nix
@@ -7,6 +7,7 @@
   lib,
   stdenv,
   pkg-config,
+  autoPatchPcHook,
   gnutls,
   p11-kit,
   openssl,
@@ -55,6 +56,7 @@ stdenv.mkDerivation {
     ++ lib.optional useDefaultExternalBrowser xdg-utils;
   nativeBuildInputs = [
     pkg-config
+    autoPatchPcHook
     autoreconfHook
   ];
 
diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index 0c66f2310825..84ebb7d55b2d 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -5,6 +5,7 @@
   gettext,
   glib,
   pkg-config,
+  autoPatchPcHook,
   polkit,
   python3,
   sqlite,
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
     vala
     gettext
     pkg-config
+    autoPatchPcHook
     gtk-doc
     meson
     libxslt
diff --git a/pkgs/tools/package-management/packagekit/qt.nix b/pkgs/tools/package-management/packagekit/qt.nix
index 1cce9329b6f4..3c03134007fe 100644
--- a/pkgs/tools/package-management/packagekit/qt.nix
+++ b/pkgs/tools/package-management/packagekit/qt.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  autoPatchPcHook,
   qttools,
   packagekit,
 }:
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchPcHook
     qttools
   ];
 
diff --git a/pkgs/tools/security/stoken/default.nix b/pkgs/tools/security/stoken/default.nix
index bef9a55bd31d..a212c492b63a 100644
--- a/pkgs/tools/security/stoken/default.nix
+++ b/pkgs/tools/security/stoken/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  autoPatchPcHook,
   libxml2,
   nettle,
   withGTK3 ? !stdenv.hostPlatform.isStatic,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    autoPatchPcHook
   ];
 
   buildInputs =
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 40eec27c5126..c0726f353659 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -23,6 +23,7 @@
   perlPackages,
   python3Packages,
   pkg-config,
+  autoPatchPcHook,
   cmake,
   ninja,
   libpaper,
@@ -271,6 +272,7 @@ rec {
     nativeBuildInputs =
       [
         pkg-config
+        autoPatchPcHook
       ]
       ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
         with texlive.bin.core;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be265ae57e5f..64c8f938a362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -654,6 +654,7 @@ with pkgs;
           };
           openssl = buildPackages.openssl.override {
             fetchurl = stdenv.fetchurlBoot;
+            patchPcFiles = false;
             buildPackages = {
               coreutils = buildPackages.coreutils.override {
                 fetchurl = stdenv.fetchurlBoot;
@@ -669,6 +670,7 @@ with pkgs;
           };
           libssh2 = buildPackages.libssh2.override {
             fetchurl = stdenv.fetchurlBoot;
+            patchPcFiles = false;
             inherit zlib openssl;
           };
           # On darwin, libkrb5 needs bootstrap_cmds which would require
@@ -683,6 +685,7 @@ with pkgs;
           libkrb5 = buildPackages.krb5.override {
             fetchurl = stdenv.fetchurlBoot;
             inherit pkg-config perl openssl;
+            patchPcFiles = false;
             withLibedit = false;
             byacc = buildPackages.byacc.override { fetchurl = stdenv.fetchurlBoot; };
             keyutils = buildPackages.keyutils.override { fetchurl = stdenv.fetchurlBoot; };
@@ -3176,6 +3179,7 @@ with pkgs;
       idnSupport = true;
       pslSupport = true;
       zstdSupport = true;
+      patchPcFiles = true;
     }
     // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
       brotliSupport = true;
