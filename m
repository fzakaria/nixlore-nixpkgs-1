From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Sat, 08 Jun 2024 14:31:10 +0000
Message-ID: <318290.patch.957e06397417@nixpkgs.nixlore.dev>
In-Reply-To: <318290@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290/commits/957e063974172eb80c601a42025b7dc92de56bc0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/deadbeef/plugins/statusnotifier.nix |  2 +-
 .../editors/jupyter-kernels/r-ark/default.nix |  4 ++--
 .../jupyter-kernels/xeus-cpp/default.nix      |  3 ++-
 .../editors/kakoune/plugins/overrides.nix     |  2 +-
 pkgs/applications/editors/kakoune/wrapper.nix |  2 +-
 pkgs/applications/editors/neovim/wrapper.nix  |  6 ++---
 .../editors/vim/plugins/overrides.nix         |  8 +++----
 .../editors/vim/plugins/utils/vim-utils.nix   |  6 ++---
 .../extensions/azdavis.millet/default.nix     |  2 +-
 .../b4dm4n.vscode-nixpkgs-fmt/default.nix     |  2 +-
 .../betterthantomorrow.calva/default.nix      |  2 +-
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../eugleo.magic-racket/default.nix           |  2 +-
 .../foxundermoon.shell-format/default.nix     |  2 +-
 .../hashicorp.terraform/default.nix           |  2 +-
 .../extensions/jebbs.plantuml/default.nix     |  2 +-
 .../kamadorueda.alejandra/default.nix         |  4 ++--
 .../extensions/ms-vscode.cpptools/default.nix |  2 +-
 .../ms-vsliveshare.vsliveshare/default.nix    |  2 +-
 .../rust-lang.rust-analyzer/default.nix       |  2 +-
 .../tecosaur.latex-utilities/default.nix      |  2 +-
 .../timonwong.shellcheck/default.nix          |  2 +-
 pkgs/applications/editors/vscode/generic.nix  |  2 +-
 .../urxvt-font-size/default.nix               |  2 +-
 .../urxvt-perl/default.nix                    |  2 +-
 .../virtualization/virtualbox/default.nix     |  2 +-
 .../window-managers/xmonad/wrapper.nix        |  3 ++-
 .../dart/build-dart-application/default.nix   |  2 +-
 .../build-dart-application/hooks/default.nix  |  8 +++----
 .../dotnet/build-dotnet-package/default.nix   |  2 +-
 .../node/build-npm-package/hooks/default.nix  |  6 ++---
 .../pkg-config-wrapper/default.nix            |  2 +-
 .../patch-rc-path-hooks/default.nix           |  4 ++--
 pkgs/build-support/writers/scripts.nix        |  5 ++++-
 pkgs/by-name/aa/aaxtomp3/package.nix          |  2 +-
 pkgs/by-name/ab/abi-dumper/package.nix        |  2 +-
 pkgs/by-name/af/affine-bin/package.nix        |  2 +-
 pkgs/by-name/am/amnezia-vpn/package.nix       |  2 +-
 pkgs/by-name/ap/apio/package.nix              |  2 +-
 pkgs/by-name/ap/appgate-sdp/package.nix       |  4 ++--
 pkgs/by-name/ap/appstream-glib/package.nix    |  2 +-
 pkgs/by-name/ap/apt-dater/package.nix         |  4 ++--
 pkgs/by-name/ap/apx/package.nix               |  2 +-
 .../ar/arch-install-scripts/package.nix       |  6 ++---
 pkgs/by-name/ar/ardour_8/package.nix          |  2 +-
 pkgs/by-name/ar/arduino-ci/package.nix        |  2 +-
 pkgs/by-name/as/asahi-fwextract/package.nix   |  4 ++--
 .../au/autenticacao-gov-pt-bin/package.nix    |  2 +-
 pkgs/by-name/au/autorandr/package.nix         |  2 +-
 pkgs/by-name/ba/babashka/package.nix          |  3 ++-
 pkgs/by-name/ba/bashblog/package.nix          |  2 +-
 pkgs/by-name/ba/bats/package.nix              |  8 +++----
 pkgs/by-name/bd/bdf2psf/package.nix           |  2 +-
 pkgs/by-name/be/bellepoule/package.nix        |  2 +-
 pkgs/by-name/bo/booster/package.nix           |  2 +-
 pkgs/by-name/ca/caja-dropbox/package.nix      |  2 +-
 pkgs/by-name/ca/canon-cups-ufr2/package.nix   |  2 +-
 .../ca/caprine-bin/build-from-appimage.nix    |  3 ++-
 pkgs/by-name/ca/catboost/package.nix          |  2 +-
 pkgs/by-name/ca/cavalcade/package.nix         |  2 +-
 pkgs/by-name/cc/ccid/package.nix              |  2 +-
 pkgs/by-name/ce/ceph/ceph.nix                 |  2 +-
 pkgs/by-name/cg/cgit/package.nix              |  6 ++---
 pkgs/by-name/ci/cinnamon/package.nix          |  2 +-
 pkgs/by-name/co/colorless/package.nix         |  2 +-
 pkgs/by-name/co/compactor/package.nix         |  2 +-
 pkgs/by-name/cr/crip/package.nix              |  2 +-
 pkgs/by-name/dc/dcp/package.nix               |  2 +-
 pkgs/by-name/de/debian-goodies/package.nix    |  2 +-
 pkgs/by-name/dg/dgoss/package.nix             |  2 +-
 pkgs/by-name/di/direnv/package.nix            |  2 +-
 pkgs/by-name/dm/dmd/generic.nix               |  2 +-
 pkgs/by-name/dp/dpkg/package.nix              |  2 +-
 pkgs/by-name/dp/dps8m/package.nix             |  4 ++--
 pkgs/by-name/dr/dropbox-cli/package.nix       |  2 +-
 pkgs/by-name/ea/easyabc/package.nix           |  2 +-
 pkgs/by-name/ed/eddie/package.nix             |  2 +-
 pkgs/by-name/el/eloquent/package.nix          |  2 +-
 pkgs/by-name/en/envoluntary/package.nix       |  2 +-
 pkgs/by-name/en/envoy/package.nix             |  4 ++--
 pkgs/by-name/fa/fac-build/package.nix         |  4 ++--
 pkgs/by-name/fa/fastmail-desktop/linux.nix    |  2 +-
 pkgs/by-name/ff/ffsend/package.nix            |  4 ++--
 pkgs/by-name/fi/fido2-manage/package.nix      |  6 ++---
 pkgs/by-name/fi/fig2dev/package.nix           |  2 +-
 .../fl/flatten-references-graph/helpers.nix   |  3 ++-
 pkgs/by-name/fl/flpsed/package.nix            |  2 +-
 pkgs/by-name/fo/folo/package.nix              |  2 +-
 pkgs/by-name/fr/freeradius/package.nix        |  2 +-
 pkgs/by-name/fw/fwknop/package.nix            |  2 +-
 pkgs/by-name/fw/fwts/package.nix              |  4 ++--
 pkgs/by-name/ga/gammu/package.nix             |  2 +-
 pkgs/by-name/gi/git-ftp/package.nix           |  2 +-
 pkgs/by-name/gi/git/package.nix               |  2 +-
 pkgs/by-name/gi/gitg/package.nix              |  2 +-
 pkgs/by-name/gi/gitolite/package.nix          |  4 ++--
 pkgs/by-name/gi/gitprompt-rs/package.nix      |  2 +-
 pkgs/by-name/gn/gnome-desktop/package.nix     |  2 +-
 pkgs/by-name/gn/gnome-shell/package.nix       |  2 +-
 pkgs/by-name/go/goawk/package.nix             |  2 +-
 pkgs/by-name/go/gonic/package.nix             |  2 +-
 .../go/google-guest-configs/package.nix       |  2 +-
 pkgs/by-name/gv/gv/package.nix                |  2 +-
 pkgs/by-name/gv/gvfs/package.nix              |  2 +-
 .../by-name/i3/i3lock-fancy-rapid/package.nix |  2 +-
 pkgs/by-name/in/inform7/package.nix           |  2 +-
 .../in/inkscape-with-extensions/package.nix   |  2 +-
 pkgs/by-name/iv/ivpn-service/package.nix      |  8 +++----
 pkgs/by-name/ju/junction/package.nix          |  2 +-
 pkgs/by-name/k3/k3sup/package.nix             |  2 +-
 pkgs/by-name/k4/k40-whisperer/package.nix     |  2 +-
 pkgs/by-name/ka/kamailio/package.nix          |  4 ++--
 pkgs/by-name/ka/kanif/package.nix             |  4 ++--
 .../kc/kcl-language-server/package.nix        |  2 +-
 pkgs/by-name/kc/kclvm/package.nix             |  2 +-
 pkgs/by-name/ke/keepass/package.nix           | 10 ++++-----
 pkgs/by-name/ke/kent/package.nix              |  2 +-
 pkgs/by-name/ke/keybase/package.nix           |  2 +-
 pkgs/by-name/kl/klavaro/package.nix           |  2 +-
 pkgs/by-name/ku/kubo/test-repoVersion.nix     |  8 +++++--
 pkgs/by-name/la/lact/package.nix              |  6 ++---
 pkgs/by-name/le/lesspipe/package.nix          |  4 ++--
 pkgs/by-name/li/libglycin/package.nix         |  2 +-
 pkgs/by-name/li/libinput-gestures/package.nix |  4 ++--
 pkgs/by-name/li/libnixxml/package.nix         |  2 +-
 pkgs/by-name/li/librenms/package.nix          |  4 ++--
 pkgs/by-name/li/libtool_2/package.nix         |  2 +-
 pkgs/by-name/li/libvirt/package.nix           |  2 +-
 .../li/lightdm-slick-greeter/package.nix      |  2 +-
 .../lo/locate-dominating-file/package.nix     |  2 +-
 pkgs/by-name/ls/lsyncd/package.nix            |  2 +-
 .../lx/lxqt-panel-profiles/package.nix        |  2 +-
 pkgs/by-name/ma/maxima/package.nix            |  2 +-
 pkgs/by-name/me/mercurial/package.nix         |  2 +-
 pkgs/by-name/me/meteor/package.nix            |  2 +-
 pkgs/by-name/mf/mfc465cnlpr/package.nix       |  2 +-
 pkgs/by-name/mf/mfc5890cnlpr/package.nix      |  2 +-
 pkgs/by-name/mf/mfc9140cdnlpr/package.nix     |  2 +-
 pkgs/by-name/mo/mosh/package.nix              |  2 +-
 pkgs/by-name/mp/mpv/package.nix               |  2 +-
 pkgs/by-name/mx/mxnet/package.nix             |  2 +-
 .../by-name/na/namespaced-openvpn/package.nix |  4 ++--
 pkgs/by-name/ne/neovide/package.nix           |  2 +-
 .../no/nodejsInstallExecutables/package.nix   |  2 +-
 .../no/nodejsInstallManuals/package.nix       |  2 +-
 pkgs/by-name/no/nordvpn/cli.nix               |  2 +-
 pkgs/by-name/no/noweb/package.nix             |  2 +-
 pkgs/by-name/nu/nuget/package.nix             |  2 +-
 pkgs/by-name/nu/nut/package.nix               |  2 +-
 pkgs/by-name/ob/objection/package.nix         |  2 +-
 pkgs/by-name/oc/octoprint/plugins.nix         |  2 +-
 pkgs/by-name/oi/oil-buku/package.nix          |  2 +-
 pkgs/by-name/op/opentofu/package.nix          |  2 +-
 pkgs/by-name/op/openvscode-server/package.nix |  2 +-
 pkgs/by-name/or/orca/package.nix              |  2 +-
 pkgs/by-name/p0/p0f/package.nix               |  2 +-
 pkgs/by-name/pa/papirus-folders/package.nix   |  2 +-
 pkgs/by-name/pd/pdfchain/package.nix          |  2 +-
 pkgs/by-name/pd/pdfmm/package.nix             |  2 +-
 pkgs/by-name/pe/petsc/package.nix             |  2 +-
 pkgs/by-name/pi/pict-rs/package.nix           |  2 +-
 pkgs/by-name/pi/pinchflat/package.nix         |  4 ++--
 pkgs/by-name/pl/plank/package.nix             |  2 +-
 pkgs/by-name/po/polkadot/package.nix          |  2 +-
 pkgs/by-name/po/pop-launcher/package.nix      |  4 ++--
 pkgs/by-name/pr/prl-tools/package.nix         |  2 +-
 pkgs/by-name/ps/ps2eps/package.nix            |  2 +-
 pkgs/by-name/qt/qtpass/package.nix            |  2 +-
 pkgs/by-name/qu/quast/package.nix             |  2 +-
 pkgs/by-name/qu/quickwit/package.nix          |  2 +-
 pkgs/by-name/r/R/package.nix                  |  2 +-
 pkgs/by-name/rc/rcs/package.nix               |  2 +-
 pkgs/by-name/rd/rdma-core/package.nix         |  2 +-
 pkgs/by-name/re/readarr/package.nix           |  2 +-
 pkgs/by-name/re/redo-apenwarr/package.nix     |  2 +-
 pkgs/by-name/ri/riseup-vpn/package.nix        |  2 +-
 pkgs/by-name/ri/rivet/package.nix             |  6 ++---
 pkgs/by-name/rm/rmate-sh/package.nix          |  2 +-
 pkgs/by-name/ru/run-npush/package.nix         |  3 ++-
 pkgs/by-name/se/seer/package.nix              |  2 +-
 pkgs/by-name/se/selinux-sandbox/package.nix   |  4 ++--
 pkgs/by-name/sh/shmig/package.nix             |  8 +++----
 pkgs/by-name/si/simutrans/package.nix         |  2 +-
 pkgs/by-name/sm/smuxi/package.nix             |  8 +++----
 pkgs/by-name/sn/snis-unwrapped/package.nix    |  2 +-
 pkgs/by-name/st/steam-unwrapped/package.nix   |  2 +-
 pkgs/by-name/st/stumpish/package.nix          |  6 ++---
 pkgs/by-name/st/styx/package.nix              |  4 ++--
 pkgs/by-name/su/surrealdb/package.nix         |  2 +-
 pkgs/by-name/sv/svix-server/package.nix       |  2 +-
 pkgs/by-name/ta/tagtime/package.nix           |  2 +-
 pkgs/by-name/ta/taoup/package.nix             |  2 +-
 pkgs/by-name/te/terracotta/package.nix        |  2 +-
 pkgs/by-name/te/terraform/package.nix         |  2 +-
 pkgs/by-name/tx/txt2man/package.nix           |  2 +-
 pkgs/by-name/ud/udisks/package.nix            |  4 ++--
 pkgs/by-name/uh/uhk-agent/package.nix         |  2 +-
 pkgs/by-name/un/unipicker/package.nix         |  4 ++--
 .../by-name/un/unix-privesc-check/package.nix |  2 +-
 pkgs/by-name/ur/urweb/package.nix             |  2 +-
 pkgs/by-name/va/vacuum-tube/package.nix       |  2 +-
 pkgs/by-name/vc/vcpkg/package.nix             |  2 +-
 pkgs/by-name/ve/vector/package.nix            |  2 +-
 pkgs/by-name/vp/vpnc-scripts/package.nix      |  2 +-
 pkgs/by-name/w3/w3m/package.nix               |  4 ++--
 pkgs/by-name/wa/warpinator/package.nix        |  2 +-
 pkgs/by-name/wg/wgetpaste/package.nix         |  2 +-
 pkgs/by-name/wi/windmill/package.nix          | 22 +++++++++----------
 pkgs/by-name/wm/wmderland/package.nix         |  2 +-
 pkgs/by-name/wm/wmii/package.nix              |  2 +-
 pkgs/by-name/xd/xdg-utils/package.nix         | 18 +++++++--------
 pkgs/by-name/xi/xivlauncher/package.nix       |  2 +-
 pkgs/by-name/xm/xmlto/package.nix             | 10 ++++-----
 pkgs/by-name/xq/xquartz/package.nix           |  4 ++--
 pkgs/by-name/ya/yabridge/package.nix          |  2 +-
 pkgs/by-name/ya/yandex-music/package.nix      |  2 +-
 pkgs/by-name/yd/ydotool/package.nix           |  2 +-
 pkgs/by-name/yo/you-get/package.nix           |  4 ++--
 pkgs/by-name/ze/zenmap/package.nix            |  2 +-
 pkgs/by-name/ze/zeronsd/package.nix           |  2 +-
 pkgs/by-name/zo/zoneminder/package.nix        |  2 +-
 pkgs/by-name/zo/zoxide/package.nix            |  2 +-
 pkgs/by-name/zs/zs-apc-spdu-ctl/package.nix   |  2 +-
 pkgs/by-name/zs/zsh-powerlevel10k/package.nix |  2 +-
 .../gnome/extensions/gsconnect/default.nix    |  2 +-
 .../gnome/extensions/pop-shell/default.nix    |  2 +-
 .../applications-menu/default.nix             |  2 +-
 .../wingpanel-indicators/keyboard/default.nix |  2 +-
 .../compilers/llvm/common/flang/tests.nix     |  3 ++-
 .../compilers/llvm/common/lldb/default.nix    |  2 +-
 pkgs/development/compilers/squeak/default.nix |  2 +-
 .../libraries/bashup-events/generic.nix       |  2 +-
 pkgs/development/misc/resholve/test.nix       |  8 +++----
 .../php-packages/gnupg/default.nix            |  4 ++--
 .../python-modules/clustershell/default.nix   |  2 +-
 .../python-modules/cram/default.nix           |  2 +-
 .../python-modules/disnake/default.nix        |  2 +-
 .../python-modules/dragonfly/default.nix      |  8 +++----
 .../git-annex-adapter/default.nix             |  2 +-
 .../python-modules/gotify/default.nix         |  8 +++----
 .../python-modules/iterfzf/default.nix        |  2 +-
 .../jupyterhub-systemdspawner/default.nix     |  2 +-
 .../mkdocs-git-authors-plugin/default.nix     |  2 +-
 .../python-modules/netmap/default.nix         |  2 +-
 .../python-modules/nextcord/default.nix       |  2 +-
 .../python-modules/nodeenv/default.nix        |  2 +-
 .../python-modules/notify-py/default.nix      |  4 ++--
 .../oslo-concurrency/default.nix              |  2 +-
 .../python-modules/pycoin/default.nix         |  2 +-
 .../python-modules/pylama/default.nix         |  2 +-
 .../python-modules/pypandoc/default.nix       |  2 +-
 .../python-modules/pypass/default.nix         |  8 +++----
 .../python-modules/pysmart/default.nix        |  2 +-
 .../python-modules/skia-pathops/default.nix   |  2 +-
 .../unstructured-api-tools/default.nix        |  2 +-
 .../development/python-modules/yq/default.nix |  2 +-
 pkgs/development/r-modules/wrapper-radian.nix |  2 +-
 .../rocm-modules/hipcc/default.nix            |  2 +-
 .../rocm-modules/hipfort/default.nix          |  2 +-
 .../rocm-modules/rocblas/default.nix          |  2 +-
 .../ruby-modules/bundled-common/functions.nix |  2 +-
 .../ruby-modules/gem-config/default.nix       |  2 +-
 .../tools/database/indradb/default.nix        |  4 ++--
 .../tools/flatpak-builder/default.nix         |  8 +++----
 pkgs/development/tools/ocaml/merlin/4.x.nix   |  4 ++--
 .../tools/ocaml/merlin/default.nix            |  4 ++--
 .../gear/kdegraphics-thumbnailers/default.nix |  3 ++-
 .../linux/minimal-bootstrap/bash/default.nix  |  4 ++--
 pkgs/os-specific/linux/systemd/default.nix    |  2 +-
 pkgs/os-specific/linux/vmware/default.nix     |  2 +-
 .../nagios-plugins/check_smartmon/default.nix |  2 +-
 pkgs/servers/sql/postgresql/generic.nix       |  2 +-
 pkgs/stdenv/linux/stage0.nix                  |  2 +-
 .../misc/opentelemetry-collector/releases.nix |  2 +-
 pkgs/tools/misc/tdarr/common.nix              |  6 ++---
 .../package-management/lix/common-lix.nix     |  2 +-
 .../nix/modular/src/libstore/package.nix      |  2 +-
 pkgs/tools/security/aflplusplus/default.nix   |  8 +++----
 278 files changed, 409 insertions(+), 394 deletions(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
index 3f7479882c59..0b56f4de326a 100644
--- a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace tools/glib-mkenums \
-      --replace /usr/bin/perl "${perl}/bin/perl"
+      --replace /usr/bin/perl "${lib.getExe perl}"
   '';
 
   installPhase = ''
diff --git a/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix b/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix
index 2c7a6be07046..33125dd7255a 100644
--- a/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix
@@ -1,4 +1,4 @@
-{ ark }:
+{ lib, ark }:
 
 # Jupyter notebook:
 # nix shell --impure --expr 'with import ./. {}; [ (jupyter.override { definitions.r = r-ark-kernel.definition; }) ]' -c jupyter-notebook
@@ -7,7 +7,7 @@
   definition = {
     displayName = "Ark R Kernel";
     argv = [
-      "${ark}/bin/ark"
+      "${lib.getExe ark}"
       "--connection_file"
       "{connection_file}"
       "--session-mode"
diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
index c595cf1eee6a..40bd64bcb4f2 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
 }:
 
@@ -14,7 +15,7 @@ let
   mkKernelSpec = std: {
     displayName = builtins.replaceStrings [ "c++" ] [ "C++ " ] std;
     argv = [
-      "${xeus-cpp}/bin/xcpp"
+      "${lib.getExe xeus-cpp}"
       "-std=${std}"
       "-f"
       "{connection_file}"
diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index 088ca3af6df5..484dc84cc7ba 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -34,7 +34,7 @@ self: super: {
 
   fzf-kak = super.fzf-kak.overrideAttrs (oldAttrs: {
     preFixup = ''
-      if [[ -x "${fzf}/bin/fzf" ]]; then
+      if [[ -x "${lib.getExe fzf}" ]]; then
         fzfImpl='${fzf}/bin/fzf'
       else
         fzfImpl='${fzf}/bin/sk'
diff --git a/pkgs/applications/editors/kakoune/wrapper.nix b/pkgs/applications/editors/kakoune/wrapper.nix
index b1db86c7e588..1181da051d93 100644
--- a/pkgs/applications/editors/kakoune/wrapper.nix
+++ b/pkgs/applications/editors/kakoune/wrapper.nix
@@ -29,7 +29,7 @@ symlinkJoin {
     # location of kak binary is used to find ../share/kak/autoload,
     # unless explicitly overriden with KAKOUNE_RUNTIME
     rm "$out/bin/kak"
-    makeWrapper "${kakoune}/bin/kak" "$out/bin/kak" \
+    makeWrapper "${lib.getExe kakoune}" "$out/bin/kak" \
       --set KAKOUNE_RUNTIME "$out/share/kak" \
       --suffix PATH : "$out/share/kak/bin"
 
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 71b7066367de..771a4d6aaf2f 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -300,7 +300,7 @@ let
                 "vim.g.loaded_${prog}_provider=0";
           in
           lib.concatStringsSep ";" [
-            (genProviderCommand "node" finalAttrs.withNodeJs "${neovim-node-client}/bin/neovim-node-host")
+            (genProviderCommand "node" finalAttrs.withNodeJs "${lib.getExe neovim-node-client}")
             (genProviderCommand "perl" finalAttrs.withPerl "${perlEnv}/bin/perl")
             (genProviderCommand "ruby" finalAttrs.withRuby "${finalAttrs.rubyEnv}/bin/neovim-ruby-host")
             (genProviderCommand "python3" finalAttrs.withPython3 "${hostPython3}/bin/nvim-python3")
@@ -313,7 +313,7 @@ let
         # wrapper with most arguments we need, excluding those that cause problems to
         # generate rplugin.vim, but still required for the final wrapper.
         finalMakeWrapperArgs = [
-          "${neovim-unwrapped}/bin/nvim"
+          "${lib.getExe neovim-unwrapped}"
           "${placeholder "out"}/bin/nvim"
         ]
         ++ [
@@ -388,7 +388,7 @@ let
           + lib.optionalString (manifestRc != null) (
             let
               manifestWrapperArgs = [
-                "${neovim-unwrapped}/bin/nvim"
+                "${lib.getExe neovim-unwrapped}"
                 "${placeholder "out"}/bin/nvim-wrapper"
               ]
               ++ finalAttrs.generatedWrapperArgs;
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 5af4641071fd..bd208db8edd7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1110,7 +1110,7 @@ assertNoAdditions {
     patches = [ ./patches/cornelis/0001-Unconditionally-use-global-binary.patch ];
     postInstall = ''
       substituteInPlace $out/ftplugin/agda.vim \
-        --subst-var-by CORNELIS "${lib.getBin cornelis}/bin/cornelis"
+        --subst-var-by CORNELIS "${lib.getExe cornelis}"
     '';
   };
 
@@ -2619,9 +2619,9 @@ assertNoAdditions {
   minimap-vim = super.minimap-vim.overrideAttrs {
     preFixup = ''
       substituteInPlace $out/plugin/minimap.vim \
-        --replace-fail "code-minimap" "${code-minimap}/bin/code-minimap"
+        --replace-fail "code-minimap" "${lib.getExe code-minimap}"
       substituteInPlace $out/bin/minimap_generator.sh \
-        --replace-fail "code-minimap" "${code-minimap}/bin/code-minimap"
+        --replace-fail "code-minimap" "${lib.getExe code-minimap}"
     '';
 
     doInstallCheck = true;
@@ -5768,7 +5768,7 @@ assertNoAdditions {
     postPatch = old.postPatch or "" + ''
       substituteInPlace ftplugin/haskell/stylish-haskell.vim --replace-fail \
         'g:stylish_haskell_command = "stylish-haskell"' \
-        'g:stylish_haskell_command = "${stylish-haskell}/bin/stylish-haskell"'
+        'g:stylish_haskell_command = "${lib.getExe stylish-haskell}"'
     '';
   });
 
diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 5fcdc8f18f4d..503d467a42b7 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -444,7 +444,7 @@ rec {
       name = "vim-gen-doc-hook";
       propagatedBuildInputs = [ vim ];
       substitutions = {
-        vimBinary = "${vim}/bin/vim";
+        vimBinary = "${lib.getExe vim}";
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
@@ -457,7 +457,7 @@ rec {
       name = "vim-command-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
       substitutions = {
-        vimBinary = "${neovim-unwrapped}/bin/nvim";
+        vimBinary = "${lib.getExe neovim-unwrapped}";
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
@@ -470,7 +470,7 @@ rec {
       name = "neovim-require-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
       substitutions = {
-        nvimBinary = "${neovim-unwrapped}/bin/nvim";
+        nvimBinary = "${lib.getExe neovim-unwrapped}";
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
diff --git a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
index 370cd2ee9ec1..f64a472f608f 100644
--- a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
@@ -19,7 +19,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."millet.server.path".default = "${millet}/bin/millet-ls"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."millet.server.path".default = "${lib.getExe millet}"' package.json | sponge package.json
   '';
   meta = {
     description = "Standard ML support for VS Code";
diff --git a/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix b/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
index 6edcaea67a7d..28a8b0d0628a 100644
--- a/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
@@ -19,7 +19,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = "${lib.getExe nixpkgs-fmt}"' package.json | sponge package.json
   '';
   meta = {
     license = lib.licenses.mit;
diff --git a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
index 4806ecb22990..47cab0acf833 100644
--- a/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix
@@ -22,7 +22,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${clojure-lsp}/bin/clojure-lsp"' package.json | sponge package.json
+    jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${lib.getExe clojure-lsp}"' package.json | sponge package.json
   '';
 
   passthru.updateScript = vscode-extension-update-script {
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f7022b0d08b0..fabecce56fcc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5648,7 +5648,7 @@ let
         ];
         postInstall = ''
           cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties.protoc.properties.path.default = "${protobuf}/bin/protoc"' package.json | sponge package.json
+          jq '.contributes.configuration.properties.protoc.properties.path.default = "${lib.getExe protobuf}"' package.json | sponge package.json
         '';
         meta = {
           license = lib.licenses.mit;
diff --git a/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix b/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
index 023488b7fe94..7e0708dc54c7 100644
--- a/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
@@ -19,7 +19,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."magicRacket.general.racketPath".default = "${racket}/bin/racket"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."magicRacket.general.racketPath".default = "${lib.getExe racket}"' package.json | sponge package.json
     jq '.contributes.configuration.properties."magicRacket.general.racoPath".default = "${racket}/bin/raco"' package.json | sponge package.json
   '';
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix b/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
index 51824f34ff6e..d6a3e47e6473 100644
--- a/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
@@ -21,7 +21,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."shellformat.path".default = "${shfmt}/bin/shfmt"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."shellformat.path".default = "${lib.getExe shfmt}"' package.json | sponge package.json
   '';
 
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
index d2d5e0995972..42d9f08ddfcf 100644
--- a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
@@ -17,7 +17,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postInstall = ''
     cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration[0].properties."terraform.languageServer.path".default = "${terraform-ls}/bin/terraform-ls"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+    ${lib.getExe jq} '.contributes.configuration[0].properties."terraform.languageServer.path".default = "${lib.getExe terraform-ls}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
   '';
 
   passthru.updateScript = vscode-extension-update-script {
diff --git a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
index bfdcf04fae9a..5f2dd2794443 100644
--- a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
@@ -19,7 +19,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."plantuml.java".default = "${plantuml}/bin/plantuml"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."plantuml.java".default = "${lib.getExe plantuml}"' package.json | sponge package.json
   '';
 
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
index a9c07334c7b0..db8ffb5c214d 100644
--- a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
@@ -22,9 +22,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
     jq -e '
       .contributes.configuration.properties."alejandra.program".default =
-        "${alejandra}/bin/alejandra" |
+        "${lib.getExe alejandra}" |
       .contributes.configurationDefaults."alejandra.program" =
-        "${alejandra}/bin/alejandra"
+        "${lib.getExe alejandra}"
     ' \
     < package.json \
     | sponge package.json
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
index 9633b0fc7152..c78c446892ca 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -37,7 +37,7 @@
 */
 
 let
-  gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
+  gdbDefaultsTo = if gdbUseFixed then "${lib.getExe gdb}" else "gdb";
   isx86Linux = stdenv.hostPlatform.system == "x86_64-linux";
   isDarwin = stdenv.hostPlatform.isDarwin;
   supported = {
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix
index b72aa226fffd..5e2640472dc2 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix
@@ -14,7 +14,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postPatch = ''
     substituteInPlace vendor.js \
-      --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
+      --replace-fail '"xsel"' '"${lib.getExe xsel}"'
   '';
 
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
index 4c2ab7990fe4..05f185ee52a0 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
@@ -77,7 +77,7 @@ vscode-utils.buildVscodeExtension {
 
   preInstall = lib.optionalString setDefaultServerPath ''
     jq '(.contributes.configuration[] | select(.title == "Server") | .properties."rust-analyzer.server.path".default) = $s' \
-      --arg s "${rust-analyzer}/bin/rust-analyzer" \
+      --arg s "${lib.getExe rust-analyzer}" \
       package.json | sponge package.json
 
     # Ensure that the previous modification worked, by searching for the binary path
diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
index 61a582529ba2..1fa24190c3c0 100644
--- a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
@@ -24,7 +24,7 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   postInstall = ''
     cd "$out/$installPrefix"
     echo -n ${finalAttrs.version} > VERSION
-    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${texlivePackages.texcount}/bin/texcount"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${lib.getExe texlivePackages.texcount}"' package.json | sponge package.json
   '';
 
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
index 49ab89c5a409..4d28d578f72b 100644
--- a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
@@ -19,7 +19,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
+    jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${lib.getExe shellcheck}"' package.json | sponge package.json
   '';
   meta = {
     description = "Integrates ShellCheck into VS Code, a linter for Shell scripts";
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0d4f23929221..7e8aadd9dc2b 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -427,7 +427,7 @@ stdenv.mkDerivation (
 
           substituteInPlace $unpacked/@vscode/sudo-prompt/index.js \
             --replace-fail "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
-            --replace-fail "/bin/bash" "${bash}/bin/bash"
+            --replace-fail "/bin/bash" "${lib.getExe bash}"
           rm -rf "$packed"
         ''
         # without this symlink loading JsChardet, the library that is used for auto encoding detection when files.autoGuessEncoding is true,
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
index dadb8358a0a9..6d076a7952be 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     substituteInPlace font-size \
       --replace "xrdb -merge" "${xrdb}/bin/xrdb -merge" \
-      --replace "xlsfonts" "${xlsfonts}/bin/xlsfonts"
+      --replace "xlsfonts" "${lib.getExe xlsfonts}"
 
     mkdir -p $out/lib/urxvt/perl
     cp font-size $out/lib/urxvt/perl
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
index 99feb02b384e..7cd1841a8883 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     substituteInPlace fullscreen \
-      --replace "wmctrl" "${wmctrl}/bin/wmctrl"
+      --replace "wmctrl" "${lib.getExe wmctrl}"
 
     mkdir -p $out/lib/urxvt/perl
     cp fullscreen $out/lib/urxvt/perl
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 43df9e9f3834..c0de06124911 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -353,7 +353,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${optionalString (extensionPack != null) ''
       mkdir -p "$share"
-      "${fakeroot}/bin/fakeroot" "${stdenv.shell}" <<EOF
+      "${lib.getExe fakeroot}" "${stdenv.shell}" <<EOF
       "$libexec/VBoxExtPackHelperApp" install \
         --base-dir "$share/ExtensionPacks" \
         --cert-dir "$share/ExtPackCertificates" \
diff --git a/pkgs/applications/window-managers/xmonad/wrapper.nix b/pkgs/applications/window-managers/xmonad/wrapper.nix
index 5128f0698827..036146385584 100644
--- a/pkgs/applications/window-managers/xmonad/wrapper.nix
+++ b/pkgs/applications/window-managers/xmonad/wrapper.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   ghcWithPackages,
   xmessage,
@@ -19,7 +20,7 @@ stdenv.mkDerivation {
     install -D ${xmonadEnv}/share/man/man1/xmonad.1.gz $out/share/man/man1/xmonad.1.gz
     makeWrapper ${xmonadEnv}/bin/xmonad $out/bin/xmonad \
       --set XMONAD_GHC "${xmonadEnv}/bin/ghc" \
-      --set XMONAD_XMESSAGE "${xmessage}/bin/xmessage"
+      --set XMONAD_XMESSAGE "${lib.getExe xmessage}"
   '';
 
   # trivial derivation
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..2522b6196c47 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -57,7 +57,7 @@ lib.extendMkDerivation {
         if dartOutputType == "aot-snapshot" then
           "${dart}/bin/dartaotruntime"
         else if (dartOutputType == "jit-snapshot" || dartOutputType == "kernel") then
-          "${dart}/bin/dart"
+          "${lib.getExe dart}"
         else if dartOutputType == "js" then
           "${nodejs}/bin/node"
         else
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
index e14dcccfef3a..9d649843e044 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
@@ -10,8 +10,8 @@
 {
   dartConfigHook = makeSetupHook {
     name = "dart-config-hook";
-    substitutions.yq = "${yq}/bin/yq";
-    substitutions.jq = "${jq}/bin/jq";
+    substitutions.yq = "${lib.getExe yq}";
+    substitutions.jq = "${lib.getExe jq}";
     substitutions.python3 = lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]));
     substitutions.packageGraphScript = ../../pub2nix/package-graph.py;
     substitutions.workspacePackageConfigScript = ../workspace-package-config.py;
@@ -19,8 +19,8 @@
   } ./dart-config-hook.sh;
   dartBuildHook = makeSetupHook {
     name = "dart-build-hook";
-    substitutions.yq = "${yq}/bin/yq";
-    substitutions.jq = "${jq}/bin/jq";
+    substitutions.yq = "${lib.getExe yq}";
+    substitutions.jq = "${lib.getExe jq}";
     meta.license = lib.licenses.mit;
   } ./dart-build-hook.sh;
   dartInstallHook = makeSetupHook {
diff --git a/pkgs/build-support/dotnet/build-dotnet-package/default.nix b/pkgs/build-support/dotnet/build-dotnet-package/default.nix
index 803dc2c7ddfe..54de2264909d 100644
--- a/pkgs/build-support/dotnet/build-dotnet-package/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-package/default.nix
@@ -111,7 +111,7 @@ let
           mkdir -p "$out"/bin
           commandName="$(basename -s .exe "$(echo "$exe" | tr "[A-Z]" "[a-z]")")"
           makeWrapper \
-            "${mono}/bin/mono" \
+            "${lib.getExe mono}" \
             "$out"/bin/"$commandName" \
             --add-flags "\"$exe\"" \
             ''${makeWrapperArgs}
diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index db5a13cad19b..ee7e7c60bcd2 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -25,8 +25,8 @@
       # Specify `diff`, `jq`, and `prefetch-npm-deps` by abspath to ensure that the user's build
       # inputs do not cause us to find the wrong binaries.
       diff = "${diffutils}/bin/diff";
-      jq = "${jq}/bin/jq";
-      prefetchNpmDeps = "${prefetch-npm-deps}/bin/prefetch-npm-deps";
+      jq = "${lib.getExe jq}";
+      prefetchNpmDeps = "${lib.getExe prefetch-npm-deps}";
 
       nodeVersion = nodejs.version;
       nodeVersionMajor = lib.versions.major nodejs.version;
@@ -50,7 +50,7 @@
       })
     ];
     substitutions = {
-      jq = "${jq}/bin/jq";
+      jq = "${lib.getExe jq}";
     };
     meta.license = lib.licenses.mit;
   } ./npm-install-hook.sh;
diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index 7ae6b0207c73..95409f1637dd 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation {
           wrapperName
           ;
         inherit (targetPlatform) darwinMinVersion;
-        expandResponseParams = "${expand-response-params}/bin/expand-response-params";
+        expandResponseParams = "${lib.getExe expand-response-params}";
       };
 
     in
diff --git a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
index 774b7c2f3be1..406c7d5d9a99 100644
--- a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
+++ b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
@@ -22,7 +22,7 @@ in
   patchRcPathCsh = makeSetupHook {
     name = "patch-rc-path-csh";
     substitutions = {
-      sed = "${gnused}/bin/sed";
+      sed = "${lib.getExe gnused}";
     };
     meta = {
       description = "Setup-hook to inject source-time PATH prefix to a Csh script";
@@ -47,7 +47,7 @@ in
   patchRcPathPosix = makeSetupHook {
     name = "patch-rc-path-posix";
     substitutions = {
-      sed = "${gnused}/bin/sed";
+      sed = "${lib.getExe gnused}";
     };
     meta = {
       description = "Setup-hook to inject source-time PATH prefix to a POSIX shell script";
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index a0cff4ab049b..79b45e56e15c 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -945,7 +945,10 @@ rec {
       (removeAttrs args [ "libraries" ])
       // {
         interpreter =
-          if libraries == [ ] then "${ruby}/bin/ruby" else "${(ruby.withPackages (ps: libraries))}/bin/ruby";
+          if libraries == [ ] then
+            "${lib.getExe ruby}"
+          else
+            "${(ruby.withPackages (ps: libraries))}/bin/ruby";
         # Rubocop doesn't seem to like running in this fashion.
         #check = (writeDash "rubocop.sh" ''
         #  exec ${lib.getExe buildRubyPackages.rubocop} "$1"
diff --git a/pkgs/by-name/aa/aaxtomp3/package.nix b/pkgs/by-name/aa/aaxtomp3/package.nix
index d08e42269245..9dd83b9d05f2 100644
--- a/pkgs/by-name/aa/aaxtomp3/package.nix
+++ b/pkgs/by-name/aa/aaxtomp3/package.nix
@@ -46,7 +46,7 @@ resholve.mkDerivation (finalAttrs: {
       "bin/aaxtomp3"
       "bin/interactiveaaxtomp3"
     ];
-    interpreter = "${bash}/bin/bash";
+    interpreter = "${lib.getExe bash}";
     inputs = [
       bc
       coreutils
diff --git a/pkgs/by-name/ab/abi-dumper/package.nix b/pkgs/by-name/ab/abi-dumper/package.nix
index cb967e29f2b2..dfc25281a3ab 100644
--- a/pkgs/by-name/ab/abi-dumper/package.nix
+++ b/pkgs/by-name/ab/abi-dumper/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace abi-dumper.pl \
       --replace-fail eu-readelf ${elfutils}/bin/eu-readelf \
       --replace-fail vtable-dumper ${vtable-dumper}/bin/vtable-dumper \
-      --replace-fail '"ctags"' '"${ctags}/bin/ctags"'
+      --replace-fail '"ctags"' '"${lib.getExe ctags}"'
   '';
 
   buildInputs = [
diff --git a/pkgs/by-name/af/affine-bin/package.nix b/pkgs/by-name/af/affine-bin/package.nix
index f26a395c878e..354715a63bf0 100644
--- a/pkgs/by-name/af/affine-bin/package.nix
+++ b/pkgs/by-name/af/affine-bin/package.nix
@@ -102,7 +102,7 @@ stdenvNoCC.mkDerivation (
             mv ./{resources,LICENSE*} $out/lib/${binName}/
             install -Dm644 "${finalAttrs.githubSourceCode}/packages/frontend/apps/electron/resources/icons/icon_${buildType}_64x64.png" $out/share/icons/hicolor/64x64/apps/${binName}.png
 
-            makeWrapper "${electron}/bin/electron" $out/bin/${binName} \
+            makeWrapper "${lib.getExe electron}" $out/bin/${binName} \
               --inherit-argv0 \
               --add-flags $out/lib/${binName}/resources/app.asar \
               --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index 73de41bbe6eb..d86899fe688d 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Upstream expects these helper executables next to the application binaries.
     substituteInPlace client/core/utils/utilities.cpp \
-      --replace-fail 'Utils::executable("openvpn", true)' 'Utils::executable("${openvpn}/bin/openvpn", false)' \
+      --replace-fail 'Utils::executable("openvpn", true)' 'Utils::executable("${lib.getExe openvpn}", false)' \
       --replace-fail 'Utils::usrExecutable("wg-quick")' 'Utils::executable("${wireguard-tools}/bin/wg-quick", false)' \
       --replace-fail 'Utils::executable("tun2socks", true)' 'Utils::executable("${tun2socks-pinned}/bin/tun2socks", false)'
 
diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
index 0d9fb3e65210..47c291db2112 100644
--- a/pkgs/by-name/ap/apio/package.nix
+++ b/pkgs/by-name/ap/apio/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       'return "${tinyprog}/bin/tinyprog --libusb --program"'
     substituteInPlace apio/util.py --replace-fail \
       '_command = apio_bin_dir / "tinyprog"' \
-      '_command = "${tinyprog}/bin/tinyprog"'
+      '_command = "${lib.getExe tinyprog}"'
 
     # semantic-version seems to not support version numbers like the one of tinyprog in Nixpkgs (1.0.24.dev114+gxxxxxxx).
     # See https://github.com/rbarrois/python-semanticversion/issues/47.
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 8274d3b9cba5..8cd53f47dfd5 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -137,11 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace "InaccessiblePaths=/mnt /srv /boot /media" "InaccessiblePaths=-/mnt -/srv -/boot -/media"
 
     substituteInPlace $out/lib/systemd/system/appgate-resolver.service \
-        --replace "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq" \
+        --replace "/usr/sbin/dnsmasq" "${lib.getExe dnsmasq}" \
         --replace "/opt/" "$out/opt/"
 
     substituteInPlace $out/opt/appgate/linux/nm.py \
-        --replace "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq"
+        --replace "/usr/sbin/dnsmasq" "${lib.getExe dnsmasq}"
 
     substituteInPlace $out/opt/appgate/linux/set_dns \
         --replace "/etc/appgate.conf" "$out/etc/appgate.conf"
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index cd38a4762c8f..8244001df2d9 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./paths.patch {
-      pngquant = "${pngquant}/bin/pngquant";
+      pngquant = "${lib.getExe pngquant}";
     })
   ];
 
diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
index 1d2d482e9274..a7b66870a3f1 100644
--- a/pkgs/by-name/ap/apt-dater/package.nix
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -51,13 +51,13 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace configure.ac \
-      --replace-fail "/usr/bin/screen" "${screen}/bin/screen" \
+      --replace-fail "/usr/bin/screen" "${lib.getExe screen}" \
       --replace-fail "/usr/bin/xsltproc" "${libxslt}/bin/xsltproc" \
       --replace-fail "man/Makefile" "" # Need /usr/share/xml/docbook/stylesheet/nwalsh can't find in nixpkgs
     substituteInPlace Makefile.am \
       --replace-fail "man" ""
     substituteInPlace build/screen_sockpath \
-      --replace-fail "/usr/bin/screen" "${screen}/bin/screen"
+      --replace-fail "/usr/bin/screen" "${lib.getExe screen}"
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 8ba1af349975..74a66bc0e808 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
 
   postPatch = ''
     substituteInPlace config/apx.json \
-      --replace-fail "/usr/share/apx/distrobox/distrobox" "${distrobox}/bin/distrobox" \
+      --replace-fail "/usr/share/apx/distrobox/distrobox" "${lib.getExe distrobox}" \
       --replace-fail "/usr/share/apx" "$out/share/apx"
     substituteInPlace settings/config.go \
       --replace-fail "/usr/share/apx/" "$out/share/apx/"
diff --git a/pkgs/by-name/ar/arch-install-scripts/package.nix b/pkgs/by-name/ar/arch-install-scripts/package.nix
index 46dac46b0b14..76d55514a4e5 100644
--- a/pkgs/by-name/ar/arch-install-scripts/package.nix
+++ b/pkgs/by-name/ar/arch-install-scripts/package.nix
@@ -72,8 +72,8 @@ resholve.mkDerivation (finalAttrs: {
         "bin/pacstrap"
       ];
 
-      # "none" for no shebang, "${bash}/bin/bash" for bash, etc.
-      interpreter = "${bash}/bin/bash";
+      # "none" for no shebang, "${lib.getExe bash}" for bash, etc.
+      interpreter = "${lib.getExe bash}";
 
       # packages resholve should resolve executables from
       inputs = [
@@ -106,7 +106,7 @@ resholve.mkDerivation (finalAttrs: {
         "$pid_unshare"
         "$mount_unshare"
         "$sd_args"
-        "${pacman}/bin/pacman"
+        "${lib.getExe pacman}"
       ];
     };
   };
diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index b98bb8f97358..53c97e558d61 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (
       sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
       patchShebangs ./tools/
       substituteInPlace libs/ardour/video_tools_paths.cc \
-        --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
+        --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${lib.getExe ffmpeg}");' \
         --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
     '';
 
diff --git a/pkgs/by-name/ar/arduino-ci/package.nix b/pkgs/by-name/ar/arduino-ci/package.nix
index 77011350a8f6..399ae11c5192 100644
--- a/pkgs/by-name/ar/arduino-ci/package.nix
+++ b/pkgs/by-name/ar/arduino-ci/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   fixupPhase = ''
-    substituteInPlace $out/bin/arduino-ci --replace "/usr/bin/env nix-shell" "${ruby}/bin/ruby"
+    substituteInPlace $out/bin/arduino-ci --replace "/usr/bin/env nix-shell" "${lib.getExe ruby}"
     wrapProgram $out/bin/arduino-ci --prefix PATH ":" "${runtimePath}"
   '';
 
diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
index f16b809eaf63..2a206a846ca3 100644
--- a/pkgs/by-name/as/asahi-fwextract/package.nix
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -24,8 +24,8 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace asahi_firmware/img4.py \
       --replace-fail 'liblzfse.so' '${lzfse}/lib/liblzfse.so'
     substituteInPlace asahi_firmware/update.py \
-      --replace-fail '"tar"' '"${gnutar}/bin/tar"' \
-      --replace-fail '"xf"' '"-x", "-I", "${gzip}/bin/gzip", "-f"'
+      --replace-fail '"tar"' '"${lib.getExe gnutar}"' \
+      --replace-fail '"xf"' '"-x", "-I", "${lib.getExe gzip}", "-f"'
   '';
 
   build-system = [ python3.pkgs.setuptools ];
diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index 53efe829cc61..1da4cb701e98 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    makeWrapper "${proot}/bin/proot" "$out/bin/${finalAttrs.meta.mainProgram}" \
+    makeWrapper "${lib.getExe proot}" "$out/bin/${finalAttrs.meta.mainProgram}" \
       --add-flags "-b" \
       --add-flags "$out/app:/app" \
       --add-flags "$out/app/bin/eidguiV2" \
diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 7cbd20c63fd3..5d815ebceb4d 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   buildPhase = ''
     substituteInPlace autorandr.py \
       --replace-fail 'os.popen("xrandr' 'os.popen("${xrandr}/bin/xrandr' \
-      --replace-fail '["xrandr"]' '["${xrandr}/bin/xrandr"]'
+      --replace-fail '["xrandr"]' '["${lib.getExe xrandr}"]'
   '';
 
   patches = [ ./0001-don-t-use-sys.executable.patch ];
diff --git a/pkgs/by-name/ba/babashka/package.nix b/pkgs/by-name/ba/babashka/package.nix
index 4954e9d20e70..7d62a1ab6768 100644
--- a/pkgs/by-name/ba/babashka/package.nix
+++ b/pkgs/by-name/ba/babashka/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenvNoCC,
   babashka-unwrapped,
   callPackage,
@@ -24,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ln -s -t $out/clojure_tools ${clojureToolsBabashka}/*.edn
     ln -s -t $out/clojure_tools ${clojureToolsBabashka}/libexec/*
 
-    makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
+    makeWrapper "${lib.getExe babashka-unwrapped}" "$out/bin/bb" \
       --inherit-argv0 \
       --set NIX_DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
       --set-default JAVA_HOME ${jdkBabashka}
diff --git a/pkgs/by-name/ba/bashblog/package.nix b/pkgs/by-name/ba/bashblog/package.nix
index 901607a53d5b..b4f95d419425 100644
--- a/pkgs/by-name/ba/bashblog/package.nix
+++ b/pkgs/by-name/ba/bashblog/package.nix
@@ -16,7 +16,7 @@ let
   # As bashblog supports various markdown processors
   # we can set flags to enable a certain processor
   markdownpl_path = "${perlPackages.TextMarkdown}/bin/Markdown.pl";
-  pandoc_path = "${pandoc}/bin/pandoc";
+  pandoc_path = "${lib.getExe pandoc}";
 
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index b3f58b58499d..2f8f69cff7fd 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -53,7 +53,7 @@ resholve.mkDerivation (finalAttrs: {
         "libexec/bats-core/*"
         "lib/bats-core/*"
       ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         bash
         coreutils
@@ -102,8 +102,8 @@ resholve.mkDerivation (finalAttrs: {
         "$BATS_TEST_NAME" = true;
         "${placeholder "out"}/libexec/bats-core/bats-exec-test" = true;
         "$BATS_LINE_REFERENCE_FORMAT" = "comma_line";
-        "$BATS_LOCKING_IMPLEMENTATION" = "${flock}/bin/flock";
-        "$parallel_binary_name" = "${parallel}/bin/parallel";
+        "$BATS_LOCKING_IMPLEMENTATION" = "${lib.getExe flock}";
+        "$parallel_binary_name" = "${lib.getExe parallel}";
         "${placeholder "out"}/libexec/bats-core/bats-preprocess" = true;
       };
       execer = [
@@ -236,7 +236,7 @@ resholve.mkDerivation (finalAttrs: {
 
         # test generates file with absolute shebang dynamically
         substituteInPlace test/install.bats --replace \
-          "/usr/bin/env bash" "${bash}/bin/bash"
+          "/usr/bin/env bash" "${lib.getExe bash}"
 
         ${bats}/bin/bats test
         touch $out
diff --git a/pkgs/by-name/bd/bdf2psf/package.nix b/pkgs/by-name/bd/bdf2psf/package.nix
index c3961a27967a..ece761548521 100644
--- a/pkgs/by-name/bd/bdf2psf/package.nix
+++ b/pkgs/by-name/bd/bdf2psf/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    substituteInPlace usr/bin/bdf2psf --replace /usr/bin/perl "${perl}/bin/perl"
+    substituteInPlace usr/bin/bdf2psf --replace /usr/bin/perl "${lib.getExe perl}"
     rm usr/share/doc/bdf2psf/changelog.gz
     mv usr "$out"
     runHook postInstall
diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
index 4e11246f990f..74e938e4db00 100644
--- a/pkgs/by-name/be/bellepoule/package.nix
+++ b/pkgs/by-name/be/bellepoule/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # Use system php
-    substituteInPlace ./sources/common/network/web_server.cpp --replace-fail "php7.4" "${php}/bin/php"
+    substituteInPlace ./sources/common/network/web_server.cpp --replace-fail "php7.4" "${lib.getExe php}"
 
     # FixUp desktop templates to point to our own output
     substituteInPlace ./build/BellePoule/debian/bellepoule.desktop.template --replace-fail "/usr" "$out"
diff --git a/pkgs/by-name/bo/booster/package.nix b/pkgs/by-name/bo/booster/package.nix
index b6636ccbf948..60615078601d 100644
--- a/pkgs/by-name/bo/booster/package.nix
+++ b/pkgs/by-name/bo/booster/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-uI6TvBtky7Bpt4SbbtwT3vdMYbI/Awy3wgPfOla1qMw=";
 
   postPatch = ''
-    substituteInPlace init/main.go --replace "/usr/bin/fsck" "${unixtools.fsck}/bin/fsck"
+    substituteInPlace init/main.go --replace "/usr/bin/fsck" "${lib.getExe unixtools.fsck}"
   '';
 
   # integration tests are run against the current kernel
diff --git a/pkgs/by-name/ca/caja-dropbox/package.nix b/pkgs/by-name/ca/caja-dropbox/package.nix
index e6e999fad8ff..a475d82ea3e1 100644
--- a/pkgs/by-name/ca/caja-dropbox/package.nix
+++ b/pkgs/by-name/ca/caja-dropbox/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  dropboxd = "${dropbox}/bin/dropbox";
+  dropboxd = "${lib.getExe dropbox}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "caja-dropbox";
diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 80d944ebdcd0..65a51a86c3b1 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -200,7 +200,7 @@ stdenv.mkDerivation rec {
         --set NIX_REDIRECTS /usr/share/cnsetuputil2=$out/usr/share/cnsetuputil2
     )
 
-    makeWrapper "${ghostscript}/bin/gs" "$out/bin/gs" \
+    makeWrapper "${lib.getExe ghostscript}" "$out/bin/gs" \
       --prefix LD_LIBRARY_PATH ":" "$out/lib" \
       --prefix PATH ":" "$out/bin"
 
diff --git a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
index a3e617153b4e..43b4d171750f 100644
--- a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
+++ b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchurl,
   appimageTools,
   lndir,
@@ -29,7 +30,7 @@ in
 
   extraInstallCommands = ''
     mkdir -p $out/share
-    "${lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
+    "${lib.getExe lndir}" -silent "${extracted}/usr/share" "$out/share"
     ln -s ${extracted}/caprine.png $out/share/icons/caprine.png
     mkdir $out/share/applications
     cp ${extracted}/caprine.desktop $out/share/applications/
diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index 347904227bf2..9784c1fa7c8b 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace cmake/common.cmake \
-      --replace-fail  "\''${RAGEL_BIN}" "${ragel}/bin/ragel" \
+      --replace-fail  "\''${RAGEL_BIN}" "${lib.getExe ragel}" \
       --replace-fail "\''${YASM_BIN}" "${yasm}/bin/yasm"
 
     shopt -s globstar
diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
index 409572deb6a7..77a73d00bedf 100644
--- a/pkgs/by-name/ca/cavalcade/package.nix
+++ b/pkgs/by-name/ca/cavalcade/package.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace cavalcade/cava.py \
-      --replace-fail '"cava"' '"${cava}/bin/cava"'
+      --replace-fail '"cava"' '"${lib.getExe cava}"'
   '';
 
   build-system = [ python3Packages.setuptools ];
diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
index ca3dc79eca8f..c719c1084426 100644
--- a/pkgs/by-name/cc/ccid/package.nix
+++ b/pkgs/by-name/cc/ccid/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     install -Dm 0444 -t $out/lib/udev/rules.d ../src/92_pcscd_ccid.rules
     substituteInPlace $out/lib/udev/rules.d/92_pcscd_ccid.rules \
-      --replace-fail "/usr/sbin/pcscd" "${pcsclite}/bin/pcscd"
+      --replace-fail "/usr/sbin/pcscd" "${lib.getExe pcsclite}"
     # Disable reference to binary that we don't build.
     substituteInPlace $out/lib/udev/rules.d/92_pcscd_ccid.rules \
       --replace-fail 'ATTRS{idVendor}=="0d46", ATTRS{idProduct}=="4081", RUN+="/usr/sbin/Kobil_mIDentity_switch"' \
diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 7f0a51e8195e..50ee2c295b7e 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -259,7 +259,7 @@ stdenv.mkDerivation {
       --replace-fail "char command[128];" "char command[256];" \
       --replace-fail "/sbin/modinfo"  "${kmod}/bin/modinfo" \
       --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
-      --replace-fail "/bin/grep" "${gnugrep}/bin/grep"
+      --replace-fail "/bin/grep" "${lib.getExe gnugrep}"
 
     # Patch remount to use full path to mount(8), otherwise ceph-fuse fails when run
     # from a systemd unit for example.
diff --git a/pkgs/by-name/cg/cgit/package.nix b/pkgs/by-name/cg/cgit/package.nix
index e56eace373ec..df20b0527a24 100644
--- a/pkgs/by-name/cg/cgit/package.nix
+++ b/pkgs/by-name/cg/cgit/package.nix
@@ -64,11 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    sed -e 's|"gzip"|"${gzip}/bin/gzip"|' \
+    sed -e 's|"gzip"|"${lib.getExe gzip}"|' \
         -e 's|"bzip2"|"${bzip2.bin}/bin/bzip2"|' \
-        -e 's|"lzip"|"${lzip}/bin/lzip"|' \
+        -e 's|"lzip"|"${lib.getExe lzip}"|' \
         -e 's|"xz"|"${xz.bin}/bin/xz"|' \
-        -e 's|"zstd"|"${zstd}/bin/zstd"|' \
+        -e 's|"zstd"|"${lib.getExe zstd}"|' \
         -i ui-snapshot.c
 
     substituteInPlace filters/html-converters/man2html \
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index ded5937f3f62..6f4f643d1edf 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace ./bin/Spices.py                   --replace-fail "subprocess.run(['/usr/bin/" "subprocess.run(['" \
                                                           --replace-fail 'subprocess.run(["/usr/bin/' 'subprocess.run(["' \
                                                           --replace-fail "msgfmt" "${gettext}/bin/msgfmt"
-      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
+      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${lib.getExe pciutils}"
       substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
       substituteInPlace ./modules/cs_user.py              --replace-fail "/usr/bin/passwd" "/run/wrappers/bin/passwd"
     popd
diff --git a/pkgs/by-name/co/colorless/package.nix b/pkgs/by-name/co/colorless/package.nix
index a5c5292c547f..36e1916e6cd8 100644
--- a/pkgs/by-name/co/colorless/package.nix
+++ b/pkgs/by-name/co/colorless/package.nix
@@ -4,7 +4,7 @@
   stdenvNoCC,
   coreutils,
   bash,
-  binSh ? "${bash}/bin/bash",
+  binSh ? "${lib.getExe bash}",
   gnused,
   less,
 }:
diff --git a/pkgs/by-name/co/compactor/package.nix b/pkgs/by-name/co/compactor/package.nix
index f6335fc6292f..b65f563f8ae4 100644
--- a/pkgs/by-name/co/compactor/package.nix
+++ b/pkgs/by-name/co/compactor/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     substituteInPlace configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
+      --replace "/usr/bin/file" "${lib.getExe file}"
   '';
 
   configureFlags = [
diff --git a/pkgs/by-name/cr/crip/package.nix b/pkgs/by-name/cr/crip/package.nix
index 49d04ef34b3c..6a74bcd78847 100644
--- a/pkgs/by-name/cr/crip/package.nix
+++ b/pkgs/by-name/cr/crip/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
       cp $script $out/bin/
 
       substituteInPlace $out/bin/$script \
-        --replace-fail '$editor = "vim";' '$editor = "${nano}/bin/nano";'
+        --replace-fail '$editor = "vim";' '$editor = "${lib.getExe nano}";'
 
       wrapProgram $out/bin/$script \
         --set PERL5LIB "${perlPackages.makePerlPath [ perlPackages.CDDB_get ]}" \
diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
index ca68a3069adc..ac646935c0a0 100644
--- a/pkgs/by-name/dc/dcp/package.nix
+++ b/pkgs/by-name/dc/dcp/package.nix
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   preBuild = ''
     make generate \
       SHELL="${bash}/bin/bash -o pipefail" \
-      PROTOC="${protobuf}/bin/protoc" \
+      PROTOC="${lib.getExe protobuf}" \
       CONTROLLER_GEN="${kubernetes-controller-tools}/bin/controller-gen"
   '';
 
diff --git a/pkgs/by-name/de/debian-goodies/package.nix b/pkgs/by-name/de/debian-goodies/package.nix
index d5c51ddefbfd..ffade28dda09 100644
--- a/pkgs/by-name/de/debian-goodies/package.nix
+++ b/pkgs/by-name/de/debian-goodies/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace debmany/debmany \
-      --replace "/usr/bin/dialog" "${dialog}/bin/dialog" \
+      --replace "/usr/bin/dialog" "${lib.getExe dialog}" \
       --replace "/usr/bin/whiptail" "${python3.pkgs.snack}/bin/whiptail"
 
     substituteInPlace dman \
diff --git a/pkgs/by-name/dg/dgoss/package.nix b/pkgs/by-name/dg/dgoss/package.nix
index 3d2bd72b154c..e4aee3dbe31e 100644
--- a/pkgs/by-name/dg/dgoss/package.nix
+++ b/pkgs/by-name/dg/dgoss/package.nix
@@ -24,7 +24,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     default = {
       scripts = [ "bin/dgoss" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         coreutils
         gnused
diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 972fdf23b41d..cceb335080c2 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-3ojb8iLIzhjUZa7Gt+gJjOFy9qm4LOrFBLZ6fk5x1HM=";
 
   # we have no bash at the moment for windows
-  env.BASH_PATH = lib.optionalString (!stdenv.hostPlatform.isWindows) "${bash}/bin/bash";
+  env.BASH_PATH = lib.optionalString (!stdenv.hostPlatform.isWindows) "${lib.getExe bash}";
 
   # Build a static executable to avoid environment runtime impurities
   env.CGO_ENABLED = 0;
diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 6c70caaefaa5..3d8f5b722c1a 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm dmd/compiler/test/dshell/test6952.d
   ''
   + lib.optionalString (lib.versionAtLeast version "2.092.2") ''
-    substituteInPlace dmd/compiler/test/dshell/test6952.d --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
+    substituteInPlace dmd/compiler/test/dshell/test6952.d --replace-fail "/usr/bin/env bash" "${lib.getExe bash}"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace phobos/std/socket.d --replace-fail "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index 6d370bbb7f06..67783d345415 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     for i in $out/bin/*; do
       if head -n 1 $i | grep -q perl; then
         substituteInPlace $i --replace-fail \
-          "${perl}/bin/perl" "${perl}/bin/perl -I $out/${perl.libPrefix}"
+          "${lib.getExe perl}" "${perl}/bin/perl -I $out/${perl.libPrefix}"
       fi
     done
 
diff --git a/pkgs/by-name/dp/dps8m/package.nix b/pkgs/by-name/dp/dps8m/package.nix
index b090321428ae..fd42ea033261 100644
--- a/pkgs/by-name/dp/dps8m/package.nix
+++ b/pkgs/by-name/dp/dps8m/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     ENV = "${coreutils-full}/bin/env";
-    GREP = "${gnugrep}/bin/grep";
-    SED = "${gnused}/bin/sed";
+    GREP = "${lib.getExe gnugrep}";
+    SED = "${lib.getExe gnused}";
     PREFIX = placeholder "out";
   };
 
diff --git a/pkgs/by-name/dr/dropbox-cli/package.nix b/pkgs/by-name/dr/dropbox-cli/package.nix
index a166110a5e34..7418a89863a6 100644
--- a/pkgs/by-name/dr/dropbox-cli/package.nix
+++ b/pkgs/by-name/dr/dropbox-cli/package.nix
@@ -15,7 +15,7 @@
 
 let
   version = "2024.04.17";
-  dropboxd = "${dropbox}/bin/dropbox";
+  dropboxd = "${lib.getExe dropbox}";
 in
 stdenv.mkDerivation {
   pname = "dropbox-cli";
diff --git a/pkgs/by-name/ea/easyabc/package.nix b/pkgs/by-name/ea/easyabc/package.nix
index 47be8da95473..d6b7b97ae748 100644
--- a/pkgs/by-name/ea/easyabc/package.nix
+++ b/pkgs/by-name/ea/easyabc/package.nix
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication {
     (replaceVars ./hardcoded-paths.patch {
       fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
       soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
-      ghostscript = "${ghostscript}/bin/gs";
+      ghostscript = "${lib.getExe ghostscript}";
     })
   ];
 
diff --git a/pkgs/by-name/ed/eddie/package.nix b/pkgs/by-name/ed/eddie/package.nix
index f4ad11d0d898..f6a70c68d9b0 100644
--- a/pkgs/by-name/ed/eddie/package.nix
+++ b/pkgs/by-name/ed/eddie/package.nix
@@ -119,7 +119,7 @@ buildDotnetModule (finalAttrs: {
       $out/share/{applications/eddie-ui.desktop,polkit-1/actions/org.airvpn.eddie.ui.elevated.policy} \
       --replace-fail /usr $out
 
-    makeWrapper "${mono}/bin/mono" $out/bin/eddie-ui \
+    makeWrapper "${lib.getExe mono}" $out/bin/eddie-ui \
       --add-flags $out/lib/eddie-ui/App.Forms.Linux.exe \
       --prefix LD_LIBRARY_PATH : ${finalAttrs.runtimeInputs} \
       ''${makeWrapperArgs[@]}
diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
index da6d4762473d..fe68eb036524 100644
--- a/pkgs/by-name/el/eloquent/package.nix
+++ b/pkgs/by-name/el/eloquent/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace troll/gjspack/bin/gjspack \
-      --replace-fail "/usr/bin/env -S gjs" "${gjs}/bin/gjs"
+      --replace-fail "/usr/bin/env -S gjs" "${lib.getExe gjs}"
 
     substituteInPlace src/languagetool.js \
       --replace-fail "/app/LanguageTool/languagetool-server.jar" "${languagetool}/share/languagetool-server.jar" \
diff --git a/pkgs/by-name/en/envoluntary/package.nix b/pkgs/by-name/en/envoluntary/package.nix
index 5ef678bcf0e1..6f4a16aef669 100644
--- a/pkgs/by-name/en/envoluntary/package.nix
+++ b/pkgs/by-name/en/envoluntary/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-AXWOU8UduQZxZWcTaOyxilbdz4BMnZlrJEFTUakFa4w=";
 
   preCheck = ''
-    export NIX_BIN_BASH="${bash}/bin/bash"
+    export NIX_BIN_BASH="${lib.getExe bash}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 785a1c757e25..ca06db27bb9b 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -104,8 +104,8 @@ buildBazelPackage rec {
     mkdir -p bazel/nix/
     substitute ${./bazel_nix.BUILD.bazel} bazel/nix/BUILD.bazel \
       --subst-var-by bash "$(type -p bash)"
-    ln -sf "${cargo}/bin/cargo" bazel/nix/cargo
-    ln -sf "${rustc}/bin/rustc" bazel/nix/rustc
+    ln -sf "${lib.getExe cargo}" bazel/nix/cargo
+    ln -sf "${lib.getExe rustc}" bazel/nix/rustc
     ln -sf "${rustc}/bin/rustdoc" bazel/nix/rustdoc
     ln -sf "${rustc.unwrapped}" bazel/nix/rustcroot
     substituteInPlace bazel/dependency_imports.bzl \
diff --git a/pkgs/by-name/fa/fac-build/package.nix b/pkgs/by-name/fa/fac-build/package.nix
index 458afbc52ba3..1139abca34f0 100644
--- a/pkgs/by-name/fa/fac-build/package.nix
+++ b/pkgs/by-name/fa/fac-build/package.nix
@@ -28,10 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace src/git.rs \
         --replace 'std::process::Command::new("git")' \
-        'std::process::Command::new("${git}/bin/git")'
+        'std::process::Command::new("${lib.getExe git}")'
     substituteInPlace tests/lib.rs \
         --replace 'std::process::Command::new("git")' \
-        'std::process::Command::new("${git}/bin/git")'
+        'std::process::Command::new("${lib.getExe git}")'
   '';
 
   meta = {
diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index be76d141a3df..392a4e230a2d 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
         "$out/share/icons/hicolor/$resdir/apps/fastmail.png"
     done
 
-    makeWrapper "${electron}/bin/electron" "$out/bin/fastmail" \
+    makeWrapper "${lib.getExe electron}" "$out/bin/fastmail" \
       --add-flags "$out/opt/fastmail/app.asar.unpacked" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]}" \
diff --git a/pkgs/by-name/ff/ffsend/package.nix b/pkgs/by-name/ff/ffsend/package.nix
index d9531adb1c39..c19dd0b0ab29 100644
--- a/pkgs/by-name/ff/ffsend/package.nix
+++ b/pkgs/by-name/ff/ffsend/package.nix
@@ -51,11 +51,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preBuild = lib.optionalString (x11Support && usesX11) (
     if preferXsel && xsel != null then
       ''
-        export XSEL_PATH="${xsel}/bin/xsel"
+        export XSEL_PATH="${lib.getExe xsel}"
       ''
     else
       ''
-        export XCLIP_PATH="${xclip}/bin/xclip"
+        export XCLIP_PATH="${lib.getExe xclip}"
       ''
   );
 
diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 8da3bb92d37e..f6de6d7131c5 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -113,18 +113,18 @@ stdenv.mkDerivation rec {
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/bin/fido2-manage-gui \
       --replace-fail "./fido2-manage.sh" "$out/bin/fido2-manage" \
-      --replace-fail "x-terminal-emulator" "${xterm}/bin/xterm" \
+      --replace-fail "x-terminal-emulator" "${lib.getExe xterm}" \
       --replace-fail "tk.Tk()" "tk.Tk(className='fido2-manage')" \
       --replace-fail 'root.title("FIDO2.1 Manager - Python version 0.1 - (c) Token2")' "root.title('Fido2 Manager')"
 
     substituteInPlace $out/bin/fido2-manage \
-      --replace-fail "grep" "${gnugrep}/bin/grep"
+      --replace-fail "grep" "${lib.getExe gnugrep}"
 
     sed -i '1i #!${pythonEnv.interpreter}' $out/bin/fido2-manage-gui
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace $out/bin/fido2-manage \
-      --replace-fail "ggrep" "${gnugrep}/bin/grep"
+      --replace-fail "ggrep" "${lib.getExe gnugrep}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/fi/fig2dev/package.nix b/pkgs/by-name/fi/fig2dev/package.nix
index a42db77a1cda..d09a5ca6788d 100644
--- a/pkgs/by-name/fi/fig2dev/package.nix
+++ b/pkgs/by-name/fi/fig2dev/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ libpng ];
 
-  env.GSEXE = "${ghostscript}/bin/gs";
+  env.GSEXE = "${lib.getExe ghostscript}";
 
   configureFlags = [ "--enable-transfig" ];
 
diff --git a/pkgs/by-name/fl/flatten-references-graph/helpers.nix b/pkgs/by-name/fl/flatten-references-graph/helpers.nix
index 45e292b5af52..14dcc229d29f 100644
--- a/pkgs/by-name/fl/flatten-references-graph/helpers.nix
+++ b/pkgs/by-name/fl/flatten-references-graph/helpers.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   bash,
   writers,
   python3Packages,
@@ -7,7 +8,7 @@ let
   writeCheckedBashBin =
     name:
     let
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
     in
     writers.makeScriptWriter {
       inherit interpreter;
diff --git a/pkgs/by-name/fl/flpsed/package.nix b/pkgs/by-name/fl/flpsed/package.nix
index 6dc2cd562c36..95ab1aa6e8c9 100644
--- a/pkgs/by-name/fl/flpsed/package.nix
+++ b/pkgs/by-name/fl/flpsed/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # replace the execvp call to ghostscript
-    sed -e '/exec_gs/ {n; s|"gs"|"${lib.getBin ghostscript}/bin/gs"|}' \
+    sed -e '/exec_gs/ {n; s|"gs"|"${lib.getExe ghostscript}"|}' \
         -i src/GsWidget.cxx
   '';
 
diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index b5c36b0cd7a8..6084f8da26d0 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r . $out/share/follow
     rm -rf $out/share/follow/{.vscode,.github}
 
-    makeWrapper "${electron}/bin/electron" "$out/bin/follow" \
+    makeWrapper "${lib.getExe electron}" "$out/bin/follow" \
       --inherit-argv0 \
       --add-flags $out/share/follow/apps/desktop \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
index 638c4c0b677c..27b476cae771 100644
--- a/pkgs/by-name/fr/freeradius/package.nix
+++ b/pkgs/by-name/fr/freeradius/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/main/checkrad.in \
-      --replace "/usr/bin/finger" "${bsd-finger}/bin/finger"
+      --replace "/usr/bin/finger" "${lib.getExe bsd-finger}"
   '';
 
   # By default, freeradius will generate Diffie-Hellman parameters and
diff --git a/pkgs/by-name/fw/fwknop/package.nix b/pkgs/by-name/fw/fwknop/package.nix
index 9ffdb5905061..2add9089f460 100644
--- a/pkgs/by-name/fw/fwknop/package.nix
+++ b/pkgs/by-name/fw/fwknop/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-iptables=${iptables}/sbin/iptables"
     (lib.enableFeature buildServer "server")
     (lib.enableFeature buildClient "client")
-    (lib.withFeatureAs wgetSupport "wget" "${wget}/bin/wget")
+    (lib.withFeatureAs wgetSupport "wget" "${lib.getExe wget}")
   ]
   ++ lib.optionalString gnupgSupport [
     "--with-gpgme"
diff --git a/pkgs/by-name/fw/fwts/package.nix b/pkgs/by-name/fw/fwts/package.nix
index c1a893b72b24..abe19a1ba69b 100644
--- a/pkgs/by-name/fw/fwts/package.nix
+++ b/pkgs/by-name/fw/fwts/package.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/lib/include/fwts_binpaths.h \
-      --replace-fail "/usr/bin/lspci"      "${pciutils}/bin/lspci" \
-      --replace-fail "/usr/sbin/dmidecode" "${dmidecode}/bin/dmidecode" \
+      --replace-fail "/usr/bin/lspci"      "${lib.getExe pciutils}" \
+      --replace-fail "/usr/sbin/dmidecode" "${lib.getExe dmidecode}" \
       --replace-fail "/usr/bin/iasl"       "${acpica-tools}/bin/iasl"
 
     substituteInPlace src/lib/src/fwts_devicetree.c \
diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 84c973f422f7..25975124e06d 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./bashcomp-dir.patch
     ./systemd.patch
     (replaceVars ./gammu-config-dialog.patch {
-      dialog = "${dialog}/bin/dialog";
+      dialog = "${lib.getExe dialog}";
     })
   ];
 
diff --git a/pkgs/by-name/gi/git-ftp/package.nix b/pkgs/by-name/gi/git-ftp/package.nix
index 5c13f6614342..057b8823f2ed 100644
--- a/pkgs/by-name/gi/git-ftp/package.nix
+++ b/pkgs/by-name/gi/git-ftp/package.nix
@@ -51,7 +51,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     git-ftp = {
       scripts = [ "bin/git-ftp" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         coreutils
         git
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index e4404ea00bb3..76e30b034241 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString withSsh ''
     for x in connect.c git-gui/lib/remote_add.tcl ; do
       substituteInPlace "$x" \
-        --subst-var-by ssh "${openssh}/bin/ssh"
+        --subst-var-by ssh "${lib.getExe openssh}"
     done
   '';
 
diff --git a/pkgs/by-name/gi/gitg/package.nix b/pkgs/by-name/gi/gitg/package.nix
index 52214c8a2154..1aaf5277d8ff 100644
--- a/pkgs/by-name/gi/gitg/package.nix
+++ b/pkgs/by-name/gi/gitg/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs meson_post_install.py
 
-    substituteInPlace tests/libgitg/test-commit.vala --replace-fail "/bin/bash" "${bash}/bin/bash"
+    substituteInPlace tests/libgitg/test-commit.vala --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
   preFixup = ''
diff --git a/pkgs/by-name/gi/gitolite/package.nix b/pkgs/by-name/gi/gitolite/package.nix
index 7a1d7ad20d55..2949fefcba16 100644
--- a/pkgs/by-name/gi/gitolite/package.nix
+++ b/pkgs/by-name/gi/gitolite/package.nix
@@ -33,9 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace ./install --replace " 2>/dev/null" ""
     substituteInPlace src/lib/Gitolite/Hooks/PostUpdate.pm \
-      --replace /usr/bin/perl "${perl}/bin/perl"
+      --replace /usr/bin/perl "${lib.getExe perl}"
     substituteInPlace src/lib/Gitolite/Hooks/Update.pm \
-      --replace /usr/bin/perl "${perl}/bin/perl"
+      --replace /usr/bin/perl "${lib.getExe perl}"
     substituteInPlace src/lib/Gitolite/Setup.pm \
       --replace hostname "${net-tools}/bin/hostname"
     substituteInPlace src/commands/sskm \
diff --git a/pkgs/by-name/gi/gitprompt-rs/package.nix b/pkgs/by-name/gi/gitprompt-rs/package.nix
index 8a7dd5f39a7b..38c1c6cdf505 100644
--- a/pkgs/by-name/gi/gitprompt-rs/package.nix
+++ b/pkgs/by-name/gi/gitprompt-rs/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage {
 
   postPatch = ''
     substituteInPlace src/main.rs \
-      --replace 'Command::new("git")' 'Command::new("${git}/bin/git")'
+      --replace 'Command::new("git")' 'Command::new("${lib.getExe git}")'
   '';
 
   meta = {
diff --git a/pkgs/by-name/gn/gnome-desktop/package.nix b/pkgs/by-name/gn/gnome-desktop/package.nix
index 53bd7c4007aa..8a971d1f4b94 100644
--- a/pkgs/by-name/gn/gnome-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./bubblewrap-paths.patch {
-      bubblewrap_bin = "${bubblewrap}/bin/bwrap";
+      bubblewrap_bin = "${lib.getExe bubblewrap}";
       inherit (builtins) storeDir;
     })
   ];
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 3c6c98093f4e..a760dc4e0ad3 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       glib_compile_schemas = "${glib.dev}/bin/glib-compile-schemas";
       gsettings = "${glib.bin}/bin/gsettings";
-      unzip = "${lib.getBin unzip}/bin/unzip";
+      unzip = "${lib.getExe unzip}";
     })
 
     # Use absolute path for libshew installation to make our patched gobject-introspection
diff --git a/pkgs/by-name/go/goawk/package.nix b/pkgs/by-name/go/goawk/package.nix
index a65a11088667..0f9d46bec0c2 100644
--- a/pkgs/by-name/go/goawk/package.nix
+++ b/pkgs/by-name/go/goawk/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [
     "-awk"
-    "${gawk}/bin/gawk"
+    "${lib.getExe gawk}"
   ];
 
   doCheck = (stdenv.system != "aarch64-darwin");
diff --git a/pkgs/by-name/go/gonic/package.nix b/pkgs/by-name/go/gonic/package.nix
index 292ea2a17133..624d8c7a61d5 100644
--- a/pkgs/by-name/go/gonic/package.nix
+++ b/pkgs/by-name/go/gonic/package.nix
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
         jukebox/jukebox.go \
         --replace-fail \
           '"mpv"' \
-          '"${lib.getBin mpv}/bin/mpv"'
+          '"${lib.getExe mpv}"'
     ''
     + ''
       substituteInPlace server/ctrlsubsonic/testdata/test* \
diff --git a/pkgs/by-name/go/google-guest-configs/package.nix b/pkgs/by-name/go/google-guest-configs/package.nix
index f3aae8205d1c..ace961e840f5 100644
--- a/pkgs/by-name/go/google-guest-configs/package.nix
+++ b/pkgs/by-name/go/google-guest-configs/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substitute ${./fix-paths.patch} fix-paths.patch \
       --subst-var out \
-      --subst-var-by nvme "${nvme-cli}/bin/nvme" \
+      --subst-var-by nvme "${lib.getExe nvme-cli}" \
       --subst-var-by sh "${stdenv.shell}" \
       --subst-var-by umount "${util-linux}/bin/umount" \
       --subst-var-by logger "${util-linux}/bin/logger"
diff --git a/pkgs/by-name/gv/gv/package.nix b/pkgs/by-name/gv/gv/package.nix
index ebd5c625c0d3..8e46e03e5d37 100644
--- a/pkgs/by-name/gv/gv/package.nix
+++ b/pkgs/by-name/gv/gv/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patchPhase = ''
     sed 's|\<gs\>|${ghostscriptX}/bin/gs|g' -i "src/"*.in
-    sed 's|"gs"|"${ghostscriptX}/bin/gs"|g' -i "src/"*.c
+    sed 's|"gs"|"${lib.getExe ghostscriptX}"|g' -i "src/"*.c
   '';
 
   doCheck = true;
diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index a325a1b12c83..47dabc4388c7 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./hardcode-ssh-path.patch {
-      ssh_program = "${lib.getBin openssh}/bin/ssh";
+      ssh_program = "${lib.getExe openssh}";
     })
   ];
 
diff --git a/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
index 30f579554150..34f00e6ec561 100644
--- a/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
+++ b/pkgs/by-name/i3/i3lock-fancy-rapid/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace i3lock-fancy-rapid.c \
-      --replace '"i3lock"' '"${i3lock}/bin/i3lock"'
+      --replace '"i3lock"' '"${lib.getExe i3lock}"'
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index bd536931b852..e062334a96c8 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     popd
 
     substituteInPlace "$out/bin/i7" \
-      --replace "/usr/bin/perl" "${perl}/bin/perl"
+      --replace "/usr/bin/perl" "${lib.getExe perl}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/in/inkscape-with-extensions/package.nix b/pkgs/by-name/in/inkscape-with-extensions/package.nix
index 1b6b8444720c..677f771c5ae9 100644
--- a/pkgs/by-name/in/inkscape-with-extensions/package.nix
+++ b/pkgs/by-name/in/inkscape-with-extensions/package.nix
@@ -29,7 +29,7 @@ symlinkJoin {
 
   postBuild = ''
     rm -f $out/bin/inkscape
-    makeWrapper "${inkscape}/bin/inkscape" "$out/bin/inkscape" --set INKSCAPE_DATADIR "$out/share"
+    makeWrapper "${lib.getExe inkscape}" "$out/bin/inkscape" --set INKSCAPE_DATADIR "$out/share"
 
     ln -s ${inkscape.man} $man
   '';
diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 3e1d381b3119..2af3d9cfa871 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
   postPatch = ''
     substituteInPlace daemon/service/platform/platform_linux.go \
       --replace-fail 'openVpnBinaryPath = "/usr/sbin/openvpn"' \
-      'openVpnBinaryPath = "${openvpn}/bin/openvpn"' \
+      'openVpnBinaryPath = "${lib.getExe openvpn}"' \
       --replace-fail 'routeCommand = "/sbin/ip route"' \
       'routeCommand = "${iproute2}/bin/ip route"'
 
@@ -60,11 +60,11 @@ buildGoModule (finalAttrs: {
       --replace-fail 'wgBinaryPath = path.Join(installDir, "wireguard-tools/wg-quick")' \
       'wgBinaryPath = "${wireguard-tools}/bin/wg-quick"' \
       --replace-fail 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
-      'wgToolBinaryPath = "${wireguard-tools}/bin/wg"' \
+      'wgToolBinaryPath = "${lib.getExe wireguard-tools}"' \
       --replace-fail 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
-      'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"' \
+      'dnscryptproxyBinPath = "${lib.getExe dnscrypt-proxy}"' \
       --replace-fail 'v2rayBinaryPath = path.Join(installDir, "v2ray/v2ray")' \
-      'v2rayBinaryPath = "${v2ray}/bin/v2ray"' \
+      'v2rayBinaryPath = "${lib.getExe v2ray}"' \
       --replace-fail 'kemHelperBinaryPath = path.Join(installDir, "kem/kem-helper")' \
       'kemHelperBinaryPath = "${placeholder "out"}/bin/kem-helper"'
   '';
diff --git a/pkgs/by-name/ju/junction/package.nix b/pkgs/by-name/ju/junction/package.nix
index 5eac562540d2..dec67f2dadb3 100644
--- a/pkgs/by-name/ju/junction/package.nix
+++ b/pkgs/by-name/ju/junction/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "1 a imports.package._findEffectiveEntryPointName = () => 're.sonny.Junction';" src/bin.js
 
     # /usr/bin/env is not accessible in build environment
-    substituteInPlace troll/gjspack/bin/gjspack --replace "/usr/bin/env -S gjs" "${gjs}/bin/gjs"
+    substituteInPlace troll/gjspack/bin/gjspack --replace "/usr/bin/env -S gjs" "${lib.getExe gjs}"
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/k3/k3sup/package.nix b/pkgs/by-name/k3/k3sup/package.nix
index 712983cc5460..7dbbb735374a 100644
--- a/pkgs/by-name/k3/k3sup/package.nix
+++ b/pkgs/by-name/k3/k3sup/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   postConfigure = ''
     substituteInPlace vendor/github.com/alexellis/go-execute/v2/exec.go \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace "/bin/bash" "${lib.getExe bash}"
   '';
 
   env.CGO_ENABLED = 0;
diff --git a/pkgs/by-name/k4/k40-whisperer/package.nix b/pkgs/by-name/k4/k40-whisperer/package.nix
index 1c8337eb5c62..04bf633ef768 100644
--- a/pkgs/by-name/k4/k40-whisperer/package.nix
+++ b/pkgs/by-name/k4/k40-whisperer/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patchPhase = ''
     substituteInPlace svg_reader.py \
-      --replace '"/usr/bin/inkscape"' '"${inkscape}/bin/inkscape"'
+      --replace '"/usr/bin/inkscape"' '"${lib.getExe inkscape}"'
   '';
 
   buildPhase = "";
diff --git a/pkgs/by-name/ka/kamailio/package.nix b/pkgs/by-name/ka/kamailio/package.nix
index 53ad92fb524a..52abc597a4ac 100644
--- a/pkgs/by-name/ka/kamailio/package.nix
+++ b/pkgs/by-name/ka/kamailio/package.nix
@@ -88,10 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     echo 'MD5="${coreutils}/bin/md5sum"' >> $out/etc/kamailio/kamctlrc
     echo 'AWK="${gawk}/bin/awk"' >> $out/etc/kamailio/kamctlrc
-    echo 'GDB="${gdb}/bin/gdb"' >> $out/etc/kamailio/kamctlrc
+    echo 'GDB="${lib.getExe gdb}"' >> $out/etc/kamailio/kamctlrc
     echo 'GREP="${gnugrep}/bin/grep "' >> $out/etc/kamailio/kamctlrc
     echo 'EGREP="${gnugrep}/bin/grep -E"' >> $out/etc/kamailio/kamctlrc
-    echo 'SED="${gnused}/bin/sed"' >> $out/etc/kamailio/kamctlrc
+    echo 'SED="${lib.getExe gnused}"' >> $out/etc/kamailio/kamctlrc
     echo 'LAST_LINE="${coreutils}/bin/tail -n 1"' >> $out/etc/kamailio/kamctlrc
     echo 'EXPR="${gnugrep}/bin/expr"' >> $out/etc/kamailio/kamctlrc
   '';
diff --git a/pkgs/by-name/ka/kanif/package.nix b/pkgs/by-name/ka/kanif/package.nix
index 9a714749a48f..88b6deef592b 100644
--- a/pkgs/by-name/ka/kanif/package.nix
+++ b/pkgs/by-name/ka/kanif/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preBuild = ''
-    substituteInPlace ./kanif --replace-fail "/usr/bin/perl" "${perl}/bin/perl"
-    substituteInPlace ./kanif --replace-fail '$taktuk_command = "taktuk";' '$taktuk_command = "${taktuk}/bin/taktuk";'
+    substituteInPlace ./kanif --replace-fail "/usr/bin/perl" "${lib.getExe perl}"
+    substituteInPlace ./kanif --replace-fail '$taktuk_command = "taktuk";' '$taktuk_command = "${lib.getExe taktuk}";'
     # Newer pod2man requires text after =item; a bare number is rejected.
     substituteInPlace ./kanif.pod --replace-fail '=item 0' '=item B<0>'
     substituteInPlace ./kanif.pod --replace-fail '=item 1' '=item B<1>'
diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
index 375a89b3a8e4..b88bbd88604f 100644
--- a/pkgs/by-name/kc/kcl-language-server/package.nix
+++ b/pkgs/by-name/kc/kcl-language-server/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-FulW9qNVVZtOoRfm+NPwQENJU9Ib1GBzcjHxk5QS70g=";
 
   env = {
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/kc/kclvm/package.nix b/pkgs/by-name/kc/kclvm/package.nix
index 67541a04700b..6b3475e712da 100644
--- a/pkgs/by-name/kc/kclvm/package.nix
+++ b/pkgs/by-name/kc/kclvm/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   env = {
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index d248a4a4977c..ed423dea0490 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -71,11 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      xsel = "${xsel}/bin/xsel";
-      xprop = "${xprop}/bin/xprop";
-      xdotool = "${xdotool}/bin/xdotool";
+      xsel = "${lib.getExe xsel}";
+      xprop = "${lib.getExe xprop}";
+      xdotool = "${lib.getExe xdotool}";
       uname = "${coreutils}/bin/uname";
-      whereis = "${unixtools.whereis}/bin/whereis";
+      whereis = "${lib.getExe unixtools.whereis}";
       gsettings = "${glib}/bin/gsettings";
     })
   ];
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -rv $outputFiles "$target"
 
     makeWrapper \
-      "${mono}/bin/mono" \
+      "${lib.getExe mono}" \
       "$out/bin/keepass" \
       --add-flags "$target/KeePass.exe" \
       --prefix PATH : "$binPaths" \
diff --git a/pkgs/by-name/ke/kent/package.nix b/pkgs/by-name/ke/kent/package.nix
index 094cf91ea90e..6973f923cfd1 100644
--- a/pkgs/by-name/ke/kent/package.nix
+++ b/pkgs/by-name/ke/kent/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace ./src/checkUmask.sh \
-      --replace-fail "/bin/bash" "${bash}/bin/bash"
+      --replace-fail "/bin/bash" "${lib.getExe bash}"
 
     substituteInPlace ./src/hg/sqlEnvTest.sh \
       --replace-fail "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
diff --git a/pkgs/by-name/ke/keybase/package.nix b/pkgs/by-name/ke/keybase/package.nix
index 02af3f41c283..4f5e80447736 100644
--- a/pkgs/by-name/ke/keybase/package.nix
+++ b/pkgs/by-name/ke/keybase/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
 
   patches = [
     (replaceVars ./fix-paths-keybase.patch {
-      gpg = "${gnupg}/bin/gpg";
+      gpg = "${lib.getExe gnupg}";
       gpg2 = "${gnupg}/bin/gpg2";
     })
   ];
diff --git a/pkgs/by-name/kl/klavaro/package.nix b/pkgs/by-name/kl/klavaro/package.nix
index 85235355eb43..879a4d473ccd 100644
--- a/pkgs/by-name/kl/klavaro/package.nix
+++ b/pkgs/by-name/kl/klavaro/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Fixes /usr/bin/file: No such file or directory
   preConfigure = ''
     substituteInPlace configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
+      --replace "/usr/bin/file" "${lib.getExe file}"
   '';
 
   # remove forbidden references to $TMPDIR
diff --git a/pkgs/by-name/ku/kubo/test-repoVersion.nix b/pkgs/by-name/ku/kubo/test-repoVersion.nix
index 25fd8fcfbf43..bdcd3d1ddd26 100644
--- a/pkgs/by-name/ku/kubo/test-repoVersion.nix
+++ b/pkgs/by-name/ku/kubo/test-repoVersion.nix
@@ -1,8 +1,12 @@
-{ runCommand, kubo }:
+{
+  lib,
+  runCommand,
+  kubo,
+}:
 
 runCommand "kubo-test-repoVersion" { } ''
   export IPFS_PATH="$TMPDIR"
-  "${kubo}/bin/ipfs" init --empty-repo
+  "${lib.getExe kubo}" init --empty-repo
   declared_repo_version='${kubo.repoVersion}'
   actual_repo_version="$(cat "$IPFS_PATH/version")"
   if [ "$declared_repo_version" != "$actual_repo_version" ]; then
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 984b724e8680..c7bd9f10ff95 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -83,16 +83,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'run_command("journalctl",'  'run_command("${systemdMinimal}/bin/journalctl",'
 
     substituteInPlace lact-daemon/src/server/handler.rs \
-      --replace-fail 'Command::new("sh")' 'Command::new("${bashNonInteractive}/bin/bash")'
+      --replace-fail 'Command::new("sh")' 'Command::new("${lib.getExe bashNonInteractive}")'
 
     substituteInPlace lact-daemon/src/server/handler.rs \
-      --replace-fail 'Command::new("clinfo")' 'Command::new("${clinfo}/bin/clinfo")'
+      --replace-fail 'Command::new("clinfo")' 'Command::new("${lib.getExe clinfo}")'
 
     substituteInPlace lact-daemon/src/server/vulkan.rs \
       --replace-fail 'Command::new("vulkaninfo")' 'Command::new("${vulkan-tools}/bin/vulkaninfo")'
 
     substituteInPlace lact-daemon/src/server/opencl.rs \
-      --replace-fail 'Command::new("clinfo")' 'Command::new("${clinfo}/bin/clinfo")'
+      --replace-fail 'Command::new("clinfo")' 'Command::new("${lib.getExe clinfo}")'
 
 
     substituteInPlace lact-daemon/src/socket.rs \
diff --git a/pkgs/by-name/le/lesspipe/package.nix b/pkgs/by-name/le/lesspipe/package.nix
index a31266eddfd6..a741f40f9cf3 100644
--- a/pkgs/by-name/le/lesspipe/package.nix
+++ b/pkgs/by-name/le/lesspipe/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${resholve.phraseSolution "lesspipe.sh" {
       scripts = [ "bin/lesspipe.sh" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         coreutils
         file
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     }}
     ${resholve.phraseSolution "lesscomplete" {
       scripts = [ "bin/lesscomplete" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         coreutils
         file
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index d8cb4a7d5938..5cf95fae263c 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
         }
         (
           replaceVars ./patch-vendor-hook.sh {
-            bwrap = "${bubblewrap}/bin/bwrap";
+            bwrap = "${lib.getExe bubblewrap}";
             jq = "${buildPackages.jq}/bin/jq";
             sponge = "${buildPackages.moreutils}/bin/sponge";
           }
diff --git a/pkgs/by-name/li/libinput-gestures/package.nix b/pkgs/by-name/li/libinput-gestures/package.nix
index 791ba50e287a..e81028af552a 100644
--- a/pkgs/by-name/li/libinput-gestures/package.nix
+++ b/pkgs/by-name/li/libinput-gestures/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace libinput-gestures \
       --replace-fail      /etc     "$out/etc" \
-      --subst-var-by libinput "${libinput}/bin/libinput" \
-      --subst-var-by wmctrl   "${wmctrl}/bin/wmctrl"
+      --subst-var-by libinput "${lib.getExe libinput}" \
+      --subst-var-by wmctrl   "${lib.getExe wmctrl}"
   '';
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/li/libnixxml/package.nix b/pkgs/by-name/li/libnixxml/package.nix
index a49a2cc78424..cb07efef6351 100644
--- a/pkgs/by-name/li/libnixxml/package.nix
+++ b/pkgs/by-name/li/libnixxml/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
 
     # Fix bash path
     substituteInPlace scripts/nixexpr2xml.in \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace "/bin/bash" "${lib.getExe bash}"
   '';
 
   preAutoreconf = ''
diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 5130606a7096..c48281912d60 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -77,7 +77,7 @@ phpPackage.buildComposerProject2 rec {
       --replace-fail '"default": "rrdtool",' '"default": "${rrdtool}/bin/rrdtool",' \
       --replace-fail '"default": "snmpgetnext",' '"default": "${net-snmp}/bin/snmpgetnext",' \
       --replace-fail '"default": "traceroute",' '"default": "/run/wrappers/bin/traceroute",' \
-      --replace-fail '"default": "/usr/bin/ipmitool",' '"default": "${ipmitool}/bin/ipmitool",' \
+      --replace-fail '"default": "/usr/bin/ipmitool",' '"default": "${lib.getExe ipmitool}",' \
       --replace-fail '"default": "/usr/bin/nfdump",' '"default": "${nfdump}/bin/nfdump",' \
       --replace-fail '"default": "/usr/bin/snmpbulkwalk",' '"default": "${net-snmp}/bin/snmpbulkwalk",' \
       --replace-fail '"default": "/usr/bin/snmpget",' '"default": "${net-snmp}/bin/snmpget",' \
@@ -86,7 +86,7 @@ phpPackage.buildComposerProject2 rec {
       --replace-fail '"default": "/usr/bin/snmpwalk",' '"default": "${net-snmp}/bin/snmpwalk",' \
       --replace-fail '"default": "/usr/bin/virsh",' '"default": "${libvirt}/bin/virsh",' \
       --replace-fail '"default": "/usr/lib/nagios/plugins",' '"default": "${monitoring-plugins}/bin",' \
-      --replace-fail '"default": "/usr/sbin/sendmail",' '"default": "${system-sendmail}/bin/sendmail",'
+      --replace-fail '"default": "/usr/sbin/sendmail",' '"default": "${lib.getExe system-sendmail}",'
 
     if grep -q /usr/bin $out/resources/definitions/config_definitions.json; then
       echo "Please patch the extra /usr/bin paths found above!"
diff --git a/pkgs/by-name/li/libtool_2/package.nix b/pkgs/by-name/li/libtool_2/package.nix
index 6f63c5a25249..042f75278559 100644
--- a/pkgs/by-name/li/libtool_2/package.nix
+++ b/pkgs/by-name/li/libtool_2/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # FILECMD was added in libtool 2.4.7; previous versions hardwired `/usr/bin/file`
   #   https://lists.gnu.org/archive/html/autotools-announce/2022-03/msg00000.html
-  env.FILECMD = "${file}/bin/file";
+  env.FILECMD = "${lib.getExe file}";
 
   postPatch =
     # libtool commit da2e352735722917bf0786284411262195a6a3f6 changed
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index cbca805325e9..b0330cb761f1 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals enableZfs [
     (replaceVars ./0002-substitute-zfs-and-zpool-commands.patch {
-      zfs = "${zfs}/bin/zfs";
+      zfs = "${lib.getExe zfs}";
       zpool = "${zfs}/bin/zpool";
     })
   ];
diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index 96805f89afc5..683fe2554a95 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/slick-greeter.vala \
-      --replace-fail "/usr/bin/numlockx" "${numlockx}/bin/numlockx" \
+      --replace-fail "/usr/bin/numlockx" "${lib.getExe numlockx}" \
       --replace-fail "/usr/share/xsessions/" "/run/current-system/sw/share/xsessions/" \
       --replace-fail "/usr/share/wayland-sessions/" "/run/current-system/sw/share/wayland-sessions/" \
       --replace-fail "/usr/bin/slick-greeter" "${placeholder "out"}/bin/slick-greeter"
diff --git a/pkgs/by-name/lo/locate-dominating-file/package.nix b/pkgs/by-name/lo/locate-dominating-file/package.nix
index d5bbca6851dd..3e711e1bd7f1 100644
--- a/pkgs/by-name/lo/locate-dominating-file/package.nix
+++ b/pkgs/by-name/lo/locate-dominating-file/package.nix
@@ -59,7 +59,7 @@ resholve.mkDerivation {
 
   solutions.default = {
     scripts = [ "bin/locate-dominating-file" ];
-    interpreter = "${bash}/bin/bash";
+    interpreter = "${lib.getExe bash}";
     inputs = [
       coreutils
       getopt
diff --git a/pkgs/by-name/ls/lsyncd/package.nix b/pkgs/by-name/ls/lsyncd/package.nix
index 90c0306b15f9..fcc88a361f24 100644
--- a/pkgs/by-name/ls/lsyncd/package.nix
+++ b/pkgs/by-name/ls/lsyncd/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace default-rsync.lua \
-      --replace "/usr/bin/rsync" "${rsync}/bin/rsync"
+      --replace "/usr/bin/rsync" "${lib.getExe rsync}"
   '';
 
   # Special flags needed on Darwin:
diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
index 932bd03b5fee..30cd4a6252ab 100644
--- a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
+++ b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     --replace-fail 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles' 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles; chmod -R u+w,g+w $XDG_DATA_HOME/lxqt-panel-profiles;'
 
     substituteInPlace usr/bin/lxqt-panel-profiles \
-    --replace-fail "/bin/bash" "${bash}/bin/bash" \
+    --replace-fail "/bin/bash" "${lib.getExe bash}" \
     --replace-fail "/usr/lib/" "$out/lib/" \
     --replace-fail "python3" "${pythonWithPyqt6}/bin/python"
 
diff --git a/pkgs/by-name/ma/maxima/package.nix b/pkgs/by-name/ma/maxima/package.nix
index da81ca504201..65208aa854a2 100644
--- a/pkgs/by-name/ma/maxima/package.nix
+++ b/pkgs/by-name/ma/maxima/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${perl}/bin/perl"
+    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${lib.getExe perl}"
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 75ee125eb8d1..7a06339fb88e 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -272,7 +272,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
               EOF
 
-              export HGTEST_REAL_HG="${mercurial}/bin/hg"
+              export HGTEST_REAL_HG="${lib.getExe mercurial}"
               # include tests for native components
               export HGMODULEPOLICY="rust+c"
               # extended timeout necessary for tests to pass on the busy CI workers
diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index 90e7b48aaa1c..11278b4f4824 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
           zlib
         ]
       }" \
-      --replace-fail "@PATCHELF@" "${patchelf}/bin/patchelf"
+      --replace-fail "@PATCHELF@" "${lib.getExe patchelf}"
 
     # Patch node.
     patchelf \
diff --git a/pkgs/by-name/mf/mfc465cnlpr/package.nix b/pkgs/by-name/mf/mfc465cnlpr/package.nix
index dc4841a2fb4a..9759771ea37c 100644
--- a/pkgs/by-name/mf/mfc465cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc465cnlpr/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
         ]
       }
     substituteInPlace $dir/lpd/psconvertij2 \
-      --replace '`which gs`' "${ghostscript}/bin/gs"
+      --replace '`which gs`' "${lib.getExe ghostscript}"
     wrapProgram $dir/lpd/psconvertij2 \
       --prefix PATH : ${
         lib.makeBinPath [
diff --git a/pkgs/by-name/mf/mfc5890cnlpr/package.nix b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
index 3a2afd6b4cd9..1d075d67e4ca 100644
--- a/pkgs/by-name/mf/mfc5890cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc5890cnlpr/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
       }
 
     substituteInPlace $dir/lpd/psconvertij2 \
-      --replace '`which gs`' "${ghostscript}/bin/gs"
+      --replace '`which gs`' "${lib.getExe ghostscript}"
 
     wrapProgram $dir/lpd/psconvertij2 \
       --prefix PATH : ${
diff --git a/pkgs/by-name/mf/mfc9140cdnlpr/package.nix b/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
index dccbf495f425..1c5b8cd22f51 100644
--- a/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc9140cdnlpr/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       }
 
     substituteInPlace $dir/lpd/psconvertij2 \
-      --replace '`which gs`' "${ghostscript}/bin/gs"
+      --replace '`which gs`' "${lib.getExe ghostscript}"
 
     wrapProgram $dir/lpd/psconvertij2 \
       --prefix PATH : ${
diff --git a/pkgs/by-name/mo/mosh/package.nix b/pkgs/by-name/mo/mosh/package.nix
index 3f97099ccea1..5e04373a1414 100644
--- a/pkgs/by-name/mo/mosh/package.nix
+++ b/pkgs/by-name/mo/mosh/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf m4
 
     substituteInPlace scripts/mosh.pl \
-      --subst-var-by ssh "${openssh}/bin/ssh" \
+      --subst-var-by ssh "${lib.getExe openssh}" \
       --subst-var-by mosh-client "$out/bin/mosh-client"
   '';
 
diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index c3983449ff9c..7ff2ad7d29ec 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -160,7 +160,7 @@ symlinkJoin {
   postBuild = ''
     # wrapProgram can't operate on symlinks
     rm "$out/bin/mpv"
-    makeWrapper "${mpv-unwrapped}/bin/mpv" "$out/bin/mpv" ${mostMakeWrapperArgs}
+    makeWrapper "${lib.getExe mpv-unwrapped}" "$out/bin/mpv" ${mostMakeWrapperArgs}
     rm "$out/bin/umpv"
     makeWrapper "${mpv-unwrapped}/bin/umpv" "$out/bin/umpv" ${umpvWrapperArgs}
   ''
diff --git a/pkgs/by-name/mx/mxnet/package.nix b/pkgs/by-name/mx/mxnet/package.nix
index ba12c3ad4642..ee8b8cdcc182 100644
--- a/pkgs/by-name/mx/mxnet/package.nix
+++ b/pkgs/by-name/mx/mxnet/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace 3rdparty/mkldnn/tests/CMakeLists.txt \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace "/bin/bash" "${lib.getExe bash}"
 
     # Build against the system version of OpenMP.
     # https://github.com/apache/incubator-mxnet/pull/12160
diff --git a/pkgs/by-name/na/namespaced-openvpn/package.nix b/pkgs/by-name/na/namespaced-openvpn/package.nix
index 2325c09d8d44..a8a9491cb6e7 100644
--- a/pkgs/by-name/na/namespaced-openvpn/package.nix
+++ b/pkgs/by-name/na/namespaced-openvpn/package.nix
@@ -28,14 +28,14 @@ python3Packages.buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace namespaced-openvpn \
-      --replace-fail "/usr/sbin/openvpn" "${openvpn}/bin/openvpn" \
+      --replace-fail "/usr/sbin/openvpn" "${lib.getExe openvpn}" \
       --replace-fail "/sbin/ip" "${iproute2}/bin/ip" \
       --replace-fail "/usr/bin/nsenter" "${util-linux}/bin/nsenter" \
       --replace-fail "/bin/mount" "${util-linux}/bin/mount" \
       --replace-fail "/bin/umount" "${util-linux}/bin/umount"
 
     substituteInPlace seal-unseal-gateway \
-      --replace-fail "/sbin/iptables" "${iptables}/bin/iptables"
+      --replace-fail "/sbin/iptables" "${lib.getExe iptables}"
   '';
 
   dontBuild = true;
diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 4cf2e11ab585..954dda5790a1 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
         ln -s ${externals} $out/third_party/externals
       '';
 
-    SKIA_GN_COMMAND = "${gn}/bin/gn";
+    SKIA_GN_COMMAND = "${lib.getExe gn}";
     SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
   };
 
diff --git a/pkgs/by-name/no/nodejsInstallExecutables/package.nix b/pkgs/by-name/no/nodejsInstallExecutables/package.nix
index fe5ae5ca9825..a63be4d96c95 100644
--- a/pkgs/by-name/no/nodejsInstallExecutables/package.nix
+++ b/pkgs/by-name/no/nodejsInstallExecutables/package.nix
@@ -15,7 +15,7 @@ makeSetupHook {
   ];
   substitutions = {
     hostNode = "${nodejs}/bin/node";
-    jq = "${jq}/bin/jq";
+    jq = "${lib.getExe jq}";
   };
   meta.license = lib.licenses.mit;
 } ./hook.sh
diff --git a/pkgs/by-name/no/nodejsInstallManuals/package.nix b/pkgs/by-name/no/nodejsInstallManuals/package.nix
index 7b9bb4c4fdb1..01c692cb1be7 100644
--- a/pkgs/by-name/no/nodejsInstallManuals/package.nix
+++ b/pkgs/by-name/no/nodejsInstallManuals/package.nix
@@ -9,7 +9,7 @@ makeSetupHook {
   name = "nodejs-install-manuals";
   propagatedBuildInputs = [ installShellFiles ];
   substitutions = {
-    jq = "${jq}/bin/jq";
+    jq = "${lib.getExe jq}";
   };
   meta.license = lib.licenses.mit;
 } ./hook.sh
diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index df9c85e17188..3a95ee2c61ce 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
 
     # hardcode the openvpn path
     old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
-    new_ovpn_path='"${openvpn}/bin/openvpn"'
+    new_ovpn_path='"${lib.getExe openvpn}"'
     substituteInPlace daemon/vpn/openvpn/config.go \
         --replace-fail "$old_ovpn_path" "$new_ovpn_path"
   '';
diff --git a/pkgs/by-name/no/noweb/package.nix b/pkgs/by-name/no/noweb/package.nix
index 4d59bb8e3e5a..1652368c2c5c 100644
--- a/pkgs/by-name/no/noweb/package.nix
+++ b/pkgs/by-name/no/noweb/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
         # NOTE: substituteInPlace breaks Icon binaries, so make sure the script
         #       uses (n)awk before calling.
         if grep -q nawk "$f"; then
-            substituteInPlace "$f" --replace "nawk" "${nawk}/bin/nawk"
+            substituteInPlace "$f" --replace "nawk" "${lib.getExe nawk}"
         fi
     done
 
diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
index 800e37bd700b..86e4e809c1f2 100644
--- a/pkgs/by-name/nu/nuget/package.nix
+++ b/pkgs/by-name/nu/nuget/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin
     makeWrapper \
-      "${mono}/bin/mono" \
+      "${lib.getExe mono}" \
       "$out/bin/nuget" \
       --add-flags "$out/lib/${finalAttrs.pname}/nuget.exe"
 
diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index 305950b908ea..498b1d043e93 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/lib/systemd/system-shutdown/nutshutdown \
-      --replace /bin/sed "${gnused}/bin/sed" \
+      --replace /bin/sed "${lib.getExe gnused}" \
       --replace /bin/sleep "${coreutils}/bin/sleep" \
       --replace /bin/systemctl "${systemd}/bin/systemctl"
 
diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
index 3090b7d979ad..3a088f2c172f 100644
--- a/pkgs/by-name/ob/objection/package.nix
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -138,7 +138,7 @@ python3Packages.buildPythonApplication {
 
   postFixup = ''
     mkdir -p "$out/bin-wrapped"
-    ln -s "${aapt}/bin/aapt2" "$out/bin-wrapped/aapt"
+    ln -s "${lib.getExe aapt}" "$out/bin-wrapped/aapt"
     BUILD_TOOLS_PATH="${androidComposition.androidsdk}/libexec/android-sdk/build-tools"
     if [ -d "$BUILD_TOOLS_PATH" ]; then
       LATEST_BUILD_TOOLS=$(ls -d "$BUILD_TOOLS_PATH"/* 2>/dev/null | sort -V | tail -1)
diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index df07ed716caa..aeabc679d63c 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -401,7 +401,7 @@ in
     preConfigure = ''
       # PrintTimeGenius ships with marlin-calc binaries for multiple architectures
       rm */analyzers/marlin-calc*
-      sed 's@"{}.{}".format(binary_base_name, machine)@"${marlin-calc}/bin/marlin-calc"@' -i */analyzers/analyze_progress.py
+      sed 's@"{}.{}".format(binary_base_name, machine)@"${lib.getExe marlin-calc}"@' -i */analyzers/analyze_progress.py
     '';
 
     meta = {
diff --git a/pkgs/by-name/oi/oil-buku/package.nix b/pkgs/by-name/oi/oil-buku/package.nix
index d1249f4ce694..04b11c48181c 100644
--- a/pkgs/by-name/oi/oil-buku/package.nix
+++ b/pkgs/by-name/oi/oil-buku/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
       "LIBDIR=/usr/local/lib/oil" "LIBDIR=${placeholder "out"}/lib"
 
     substituteInPlace src/json-to-line.jq --replace \
-      "/usr/bin/env -S jq" "${jq}/bin/jq"
+      "/usr/bin/env -S jq" "${lib.getExe jq}"
 
     substituteInPlace src/format-columns.awk --replace \
       "/usr/bin/env -S awk" "${gawk}/bin/awk"
diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index f875a67f384a..aa3a60885e2c 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -189,7 +189,7 @@ let
 
                 # Create a wrapper for opentofu to point it to the plugins dir.
                 mkdir -p $out/bin/
-                makeWrapper "${opentofu}/bin/tofu" "$out/bin/tofu" \
+                makeWrapper "${lib.getExe opentofu}" "$out/bin/tofu" \
                   --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
                   --prefix PATH : "${lib.makeBinPath wrapperInputs}"
               '';
diff --git a/pkgs/by-name/op/openvscode-server/package.nix b/pkgs/by-name/op/openvscode-server/package.nix
index 856519dfbe52..b29cb8cca5d3 100644
--- a/pkgs/by-name/op/openvscode-server/package.nix
+++ b/pkgs/by-name/op/openvscode-server/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     npm_config_progress = false;
 
     # for --fixup-lockfile
-    prefetchNpmDeps = "${prefetch-npm-deps}/bin/prefetch-npm-deps";
+    prefetchNpmDeps = "${lib.getExe prefetch-npm-deps}";
     forceGitDeps = true;
 
   };
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 4b738cb46d0d..bc3f0b414cf6 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -81,7 +81,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
     (replaceVars ./fix-paths.patch {
       pgrep = "${procps}/bin/pgrep";
-      xkbcomp = "${xkbcomp}/bin/xkbcomp";
+      xkbcomp = "${lib.getExe xkbcomp}";
     })
   ];
 
diff --git a/pkgs/by-name/p0/p0f/package.nix b/pkgs/by-name/p0/p0f/package.nix
index 1fadb2ccc935..e067bdc31e71 100644
--- a/pkgs/by-name/p0/p0f/package.nix
+++ b/pkgs/by-name/p0/p0f/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     substituteInPlace config.h --replace "p0f.fp" "$out/etc/p0f.fp"
-    substituteInPlace build.sh --replace "/bin/bash" "${bash}/bin/bash"
+    substituteInPlace build.sh --replace "/bin/bash" "${lib.getExe bash}"
     ./build.sh
     cd tools && make && cd ..
   '';
diff --git a/pkgs/by-name/pa/papirus-folders/package.nix b/pkgs/by-name/pa/papirus-folders/package.nix
index 45926349f2e9..2b6c956d2828 100644
--- a/pkgs/by-name/pa/papirus-folders/package.nix
+++ b/pkgs/by-name/pa/papirus-folders/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   patchPhase = ''
-    substituteInPlace ./papirus-folders --replace "getent" "${getent}/bin/getent"
+    substituteInPlace ./papirus-folders --replace "getent" "${lib.getExe getent}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/pd/pdfchain/package.nix b/pkgs/by-name/pd/pdfchain/package.nix
index e755f2331169..1a97e7864b71 100644
--- a/pkgs/by-name/pd/pdfchain/package.nix
+++ b/pkgs/by-name/pd/pdfchain/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/constant.h \
-        --replace '"pdftk"' '"${pdftk}/bin/pdftk"' \
+        --replace '"pdftk"' '"${lib.getExe pdftk}"' \
         --replace "/usr/share" "$out/share"
   '';
 
diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 631603b98a66..a1ecf1b11727 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -31,7 +31,7 @@ resholve.mkDerivation (finalAttrs: {
     scripts = [
       "bin/pdfmm"
     ];
-    interpreter = "${bash}/bin/bash";
+    interpreter = "${lib.getExe bash}";
     inputs = [
       coreutils
       ghostscript
diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 73e8f36246b2..563bf56046ed 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs ./lib/petsc/bin
 
     substituteInPlace config/example_template.py \
-      --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
+      --replace-fail "/usr/bin/env bash" "${lib.getExe bash}"
 
     substituteInPlace config/BuildSystem/config/packages/petsc4py.py \
       --replace-fail "installLibPath = os.path.join(self.installDir, 'lib')" \
diff --git a/pkgs/by-name/pi/pict-rs/package.nix b/pkgs/by-name/pi/pict-rs/package.nix
index 2506fdcb373e..33b16fe4efe8 100644
--- a/pkgs/by-name/pi/pict-rs/package.nix
+++ b/pkgs/by-name/pi/pict-rs/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     # needed for internal protobuf c wrapper library
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/pi/pinchflat/package.nix b/pkgs/by-name/pi/pinchflat/package.nix
index e509ac90ef0d..7e5018c46df2 100644
--- a/pkgs/by-name/pi/pinchflat/package.nix
+++ b/pkgs/by-name/pi/pinchflat/package.nix
@@ -60,12 +60,12 @@ beamPackages.mixRelease rec {
     # phoenixframework expects platform-specific tailwind/esbuild binaries in a specific location:
     # tailwind: https://github.com/phoenixframework/tailwind/blob/194ab0f979782e4ccf2fe796042bf8e20967df93/lib/tailwind.ex#L243-L251
     for target in linux-x64 linux-arm64 macos-x64 macos-arm64; do
-      ln -s "${tailwindcss}/bin/tailwindcss" "_build/tailwind-$target"
+      ln -s "${lib.getExe tailwindcss}" "_build/tailwind-$target"
     done
 
     # esbuild: https://github.com/phoenixframework/esbuild/blob/v0.10.0/lib/esbuild.ex#L270-L300
     for target in linux-x64 linux-arm64 darwin-x64 darwin-arm64; do
-      ln -s "${esbuild}/bin/esbuild" "_build/esbuild-$target"
+      ln -s "${lib.getExe esbuild}" "_build/esbuild-$target"
     done
 
     mix do deps.loadpaths --no-deps-check, tailwind default --minify + esbuild default --minify + phx.digest
diff --git a/pkgs/by-name/pl/plank/package.nix b/pkgs/by-name/pl/plank/package.nix
index e15f07ab0891..5ced7d00ffbd 100644
--- a/pkgs/by-name/pl/plank/package.nix
+++ b/pkgs/by-name/pl/plank/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace ./configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
+      --replace "/usr/bin/file" "${lib.getExe file}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index 1b7ba5dd3c7a..04aceb450666 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     OPENSSL_NO_VENDOR = 1;
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
index e3e82e895538..0df3c7ea491e 100644
--- a/pkgs/by-name/po/pop-launcher/package.nix
+++ b/pkgs/by-name/po/pop-launcher/package.nix
@@ -63,9 +63,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace plugins/src/scripts/mod.rs \
         --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
     substituteInPlace plugins/src/calc/mod.rs \
-        --replace-fail 'Command::new("qalc")' 'Command::new("${libqalculate}/bin/qalc")'
+        --replace-fail 'Command::new("qalc")' 'Command::new("${lib.getExe libqalculate}")'
     substituteInPlace plugins/src/find/mod.rs \
-        --replace-fail 'spawn("fd")' 'spawn("${fd}/bin/fd")'
+        --replace-fail 'spawn("fd")' 'spawn("${lib.getExe fd}")'
     substituteInPlace plugins/src/terminal/mod.rs \
         --replace-fail '/usr/bin/gnome-terminal' 'gnome-terminal'
   '';
diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 19a610c9d2da..842abb009d21 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
       done
 
       substituteInPlace ../99prltoolsd-hibernate \
-        --replace-fail "/bin/bash" "${bash}/bin/bash"
+        --replace-fail "/bin/bash" "${lib.getExe bash}"
 
       install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d
     )
diff --git a/pkgs/by-name/ps/ps2eps/package.nix b/pkgs/by-name/ps/ps2eps/package.nix
index c726413f2896..4baddce21407 100644
--- a/pkgs/by-name/ps/ps2eps/package.nix
+++ b/pkgs/by-name/ps/ps2eps/package.nix
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage rec {
   };
   patches = [
     (replaceVars ./hardcode-deps.patch {
-      gs = "${ghostscript}/bin/gs";
+      gs = "${lib.getExe ghostscript}";
       # bbox cannot be substituted here because replaceVars doesn't know what
       # will be the $out path of the main derivation
       bbox = null;
diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index af2d1694003c..1398ce531f77 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/qtpass.cpp \
-      --replace-fail "/usr/bin/qrencode" "${qrencode}/bin/qrencode"
+      --replace-fail "/usr/bin/qrencode" "${lib.getExe qrencode}"
   '';
 
   buildInputs = [
diff --git a/pkgs/by-name/qu/quast/package.nix b/pkgs/by-name/qu/quast/package.nix
index 84dbd28329b8..a5dfef6fbb5b 100644
--- a/pkgs/by-name/qu/quast/package.nix
+++ b/pkgs/by-name/qu/quast/package.nix
@@ -38,7 +38,7 @@ pythonPackages.buildPythonApplication rec {
 
   installPhase = ''
     substituteInPlace quast_libs/bedtools/Makefile \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace "/bin/bash" "${lib.getExe bash}"
     mkdir -p "$out/${python.sitePackages}"
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
     ${python.pythonOnBuildForHost.interpreter} setup.py install \
diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index 20f4183759cf..d7e85640f128 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
 
     # needed for internal protobuf c wrapper library
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 7310f114d555..771561727974 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
       AWK=$(type -p gawk)
       CC=$(type -p cc)
       CXX=$(type -p c++)
-      FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
+      FC="${lib.getExe gfortran}" F77="${lib.getExe gfortran}"
       ${if enableJava then "JAVA_HOME='${jdk}'" else "--disable-java"}
       RANLIB=$(type -p ranlib)
       CURL_CONFIG="${lib.getExe' (lib.getDev curl) "curl-config"}"
diff --git a/pkgs/by-name/rc/rcs/package.nix b/pkgs/by-name/rc/rcs/package.nix
index 73fec8b194e5..2cec872d286e 100644
--- a/pkgs/by-name/rc/rcs/package.nix
+++ b/pkgs/by-name/rc/rcs/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     NIX_CFLAGS_COMPILE = "-std=c99";
-    ac_cv_path_ED = "${ed}/bin/ed";
+    ac_cv_path_ED = "${lib.getExe ed}";
     DIFF = "${diffutils}/bin/diff";
     DIFF3 = "${diffutils}/bin/diff3";
   };
diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 5bdd7b631ae0..1c7a347999d2 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     for pls in ibfindnodesusing.pl ibidsverify.pl check_lft_balance.pl; do
       echo "wrapping $pls"
       substituteInPlace $out/bin/$pls \
-        --replace-fail "${perl}/bin/perl" "${perl}/bin/perl -I $scripts/${perl.libPrefix}"
+        --replace-fail "${lib.getExe perl}" "${perl}/bin/perl -I $scripts/${perl.libPrefix}"
       moveToOutput bin/$pls "$scripts"
     done
   '';
diff --git a/pkgs/by-name/re/readarr/package.nix b/pkgs/by-name/re/readarr/package.nix
index 78a0bd08d1e2..66d45a3257e2 100644
--- a/pkgs/by-name/re/readarr/package.nix
+++ b/pkgs/by-name/re/readarr/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}/.
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Readarr \
+    makeWrapper "${lib.getExe dotnet-runtime}" $out/bin/Readarr \
       --add-flags "$out/share/${pname}-${version}/Readarr.dll" \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
diff --git a/pkgs/by-name/re/redo-apenwarr/package.nix b/pkgs/by-name/re/redo-apenwarr/package.nix
index 71b0967cd2df..1b27e58145de 100644
--- a/pkgs/by-name/re/redo-apenwarr/package.nix
+++ b/pkgs/by-name/re/redo-apenwarr/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/include" "${lib.getDev stdenv.cc.libc}/include"
 
     substituteInPlace t/200-shell/nonshelltest.do \
-      --replace-fail "/usr/bin/env perl" "${perl}/bin/perl"
+      --replace-fail "/usr/bin/env perl" "${lib.getExe perl}"
 
     # See https://github.com/apenwarr/redo/pull/47
     substituteInPlace minimal/do \
diff --git a/pkgs/by-name/ri/riseup-vpn/package.nix b/pkgs/by-name/ri/riseup-vpn/package.nix
index 90ed5a75cda0..c87717812c55 100644
--- a/pkgs/by-name/ri/riseup-vpn/package.nix
+++ b/pkgs/by-name/ri/riseup-vpn/package.nix
@@ -150,7 +150,7 @@ buildGoModule (finalAttrs: {
       postPatch = ''
         substituteInPlace bitmask-root \
           --replace 'swhich("ip")' '"${iproute2}/bin/ip"' \
-          --replace 'swhich("iptables")' '"${iptables}/bin/iptables"' \
+          --replace 'swhich("iptables")' '"${lib.getExe iptables}"' \
           --replace 'swhich("ip6tables")' '"${iptables}/bin/ip6tables"' \
           --replace 'swhich("sysctl")' '"${procps}/bin/sysctl"' \
           --replace /usr/sbin/openvpn ${openvpn}/bin/openvpn
diff --git a/pkgs/by-name/ri/rivet/package.nix b/pkgs/by-name/ri/rivet/package.nix
index 7f2ede938adc..a2e44460c3f6 100644
--- a/pkgs/by-name/ri/rivet/package.nix
+++ b/pkgs/by-name/ri/rivet/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
       --replace-fail 'if test $HEPMC_VERSION -le 310; then' 'if false; then'
     substituteInPlace bin/rivet-build.in \
       --replace-fail 'num_jobs=$(getconf _NPROCESSORS_ONLN)' 'num_jobs=''${NIX_BUILD_CORES:-$(getconf _NPROCESSORS_ONLN)}' \
-      --replace-fail 'which' '"${which}/bin/which"' \
+      --replace-fail 'which' '"${lib.getExe which}"' \
       --replace-fail 'mycxx=' 'mycxx=${stdenv.cc}/bin/${
         if stdenv.cc.isClang or false then "clang++" else "g++"
       }  #' \
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
 
   preInstall = ''
     substituteInPlace bin/make-plots \
-      --replace-fail '"which"' '"${which}/bin/which"' \
+      --replace-fail '"which"' '"${lib.getExe which}"' \
       --replace-fail '"latex"' '"'$latex'/bin/latex"' \
       --replace-fail '"dvips"' '"'$latex'/bin/dvips"' \
       --replace-fail '"ps2pdf"' '"${ghostscript}/bin/ps2pdf"' \
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
       --replace-fail '"kpsewhich"' '"'$latex'/bin/kpsewhich"' \
       --replace-fail '"convert"' '"${graphicsmagick-imagemagick-compat.out}/bin/convert"'
     substituteInPlace bin/rivet \
-      --replace-fail '"less"' '"${less}/bin/less"'
+      --replace-fail '"less"' '"${lib.getExe less}"'
     substituteInPlace bin/rivet-mkhtml-tex \
       --replace-fail '"make-plots"' \"$out/bin/make-plots\" \
       --replace-fail '"rivet-cmphistos"' \"$out/bin/rivet-cmphistos\" \
diff --git a/pkgs/by-name/rm/rmate-sh/package.nix b/pkgs/by-name/rm/rmate-sh/package.nix
index cfb137e8592d..7d212755f832 100644
--- a/pkgs/by-name/rm/rmate-sh/package.nix
+++ b/pkgs/by-name/rm/rmate-sh/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace rmate \
       --replace-fail \
         'echo "hostname"' \
-        'echo "${hostname}/bin/hostname"'
+        'echo "${lib.getExe hostname}"'
     patsh -f rmate -s ${builtins.storeDir} --path "$HOST_PATH"
 
     runHook postBuild
diff --git a/pkgs/by-name/ru/run-npush/package.nix b/pkgs/by-name/ru/run-npush/package.nix
index 9dcb411c4bf4..28405bfb0f9f 100644
--- a/pkgs/by-name/ru/run-npush/package.nix
+++ b/pkgs/by-name/ru/run-npush/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   runtimeShell,
   symlinkJoin,
   writeShellScriptBin,
@@ -19,7 +20,7 @@ let
       chmod 644 levels/*
     fi
     echo "Now calling npush"
-    exec "${npush}/bin/npush"
+    exec "${lib.getExe npush}"
   '';
 in
 symlinkJoin {
diff --git a/pkgs/by-name/se/seer/package.nix b/pkgs/by-name/se/seer/package.nix
index 991d70136bbb..931d44ac2219 100644
--- a/pkgs/by-name/se/seer/package.nix
+++ b/pkgs/by-name/se/seer/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     substituteInPlace src/{SeerGdbConfigPage,SeerMainWindow,SeerGdbWidget}.cpp \
-      --replace-fail "/usr/bin/gdb" "${gdb}/bin/gdb"
+      --replace-fail "/usr/bin/gdb" "${lib.getExe gdb}"
   '';
 
   buildInputs = with kdePackages; [
diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
index 1fcd25e74235..8416f075717c 100644
--- a/pkgs/by-name/se/selinux-sandbox/package.nix
+++ b/pkgs/by-name/se/selinux-sandbox/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/share/sandbox/start" "${placeholder "out"}/share/sandbox/start" \
       --replace-fail "/usr/bin/cut" "${coreutils}/bin/cut" \
       --replace-fail "/usr/bin/Xephyr" "${xorg-server}/bin/Xepyhr" \
-      --replace-fail "/usr/bin/Xwayland" "${xwayland}/bin/Xwayland" \
+      --replace-fail "/usr/bin/Xwayland" "${lib.getExe xwayland}" \
       --replace-fail "secon" "${policycoreutils}/bin/secon"
     substituteInPlace sandbox \
       --replace-fail "/usr/sbin/seunshare" "$out/bin/seunshare" \
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/bin/openbox" "${openbox}/bin/openbox" \
       --replace-fail "#!/bin/sh" "#!${bash}/bin/sh" \
       --replace-fail "dbus-" "${dbus}/bin/dbus-" \
-      --replace-fail "/usr/bin/xmodmap" "${xmodmap}/bin/xmodmap" \
+      --replace-fail "/usr/bin/xmodmap" "${lib.getExe xmodmap}" \
       --replace-fail "/usr/bin/shred" "${coreutils}/bin/shred" \
       --replace-fail "/usr/bin/test" "${coreutils}/bin/test"
     patchShebangs --host sandboxX.sh sandbox start sandbox.init
diff --git a/pkgs/by-name/sh/shmig/package.nix b/pkgs/by-name/sh/shmig/package.nix
index 2bc206288dfe..741b496c95a4 100644
--- a/pkgs/by-name/sh/shmig/package.nix
+++ b/pkgs/by-name/sh/shmig/package.nix
@@ -33,11 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace shmig \
       --replace "\`which mysql\`" "${lib.optionalString withMySQL "${mariadb.client}/bin/mysql"}" \
       --replace "\`which psql\`" "${lib.optionalString withPSQL "${postgresql}/bin/psql"}" \
-      --replace "\`which sqlite3\`" "${lib.optionalString withSQLite "${sqlite}/bin/sqlite3"}" \
+      --replace "\`which sqlite3\`" "${lib.optionalString withSQLite "${lib.getExe sqlite}"}" \
       --replace "awk" "${gawk}/bin/awk" \
-      --replace "grep" "${gnugrep}/bin/grep" \
-      --replace "find" "${findutils}/bin/find" \
-      --replace "sed" "${gnused}/bin/sed"
+      --replace "grep" "${lib.getExe gnugrep}" \
+      --replace "find" "${lib.getExe findutils}" \
+      --replace "sed" "${lib.getExe gnused}"
   '';
 
   preBuild = ''
diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index a98eada88762..ff36cd3ece17 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -95,7 +95,7 @@ let
         ''
           mkdir -p "$out/share/simutrans/${pakName}"
           cd "$out/share/simutrans/${pakName}"
-          "${unzip}/bin/unzip" "${src}"
+          "${lib.getExe unzip}" "${src}"
           chmod -R +w . # some zipfiles need that
 
           set +o pipefail # no idea why it's needed
diff --git a/pkgs/by-name/sm/smuxi/package.nix b/pkgs/by-name/sm/smuxi/package.nix
index d4685e451cd9..dd8d949b9433 100644
--- a/pkgs/by-name/sm/smuxi/package.nix
+++ b/pkgs/by-name/sm/smuxi/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-message-buffer" \
+    makeWrapper "${lib.getExe mono}" "$out/bin/smuxi-message-buffer" \
       --add-flags "$out/lib/smuxi/smuxi-message-buffer.exe" \
       --prefix ${runtimeLoaderEnvVariableName} : ${
         lib.makeLibraryPath [
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
         ]
       }
 
-    makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-server" \
+    makeWrapper "${lib.getExe mono}" "$out/bin/smuxi-server" \
       --add-flags "$out/lib/smuxi/smuxi-server.exe" \
       --prefix ${runtimeLoaderEnvVariableName} : ${
         lib.makeLibraryPath [
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
         ]
       }
 
-    makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-frontend-stfl" \
+    makeWrapper "${lib.getExe mono}" "$out/bin/smuxi-frontend-stfl" \
       --add-flags "$out/lib/smuxi/smuxi-frontend-stfl.exe" \
       --prefix ${runtimeLoaderEnvVariableName} : ${
         lib.makeLibraryPath [
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
         ]
       }
 
-    makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-frontend-gnome" \
+    makeWrapper "${lib.getExe mono}" "$out/bin/smuxi-frontend-gnome" \
       --add-flags "$out/lib/smuxi/smuxi-frontend-gnome.exe" \
       --prefix ${runtimeLoaderEnvVariableName} : ${
         lib.makeLibraryPath [
diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index e92f139dfafe..dbdf58e26bb2 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
     substituteInPlace snis_text_to_speech.sh \
       --replace-fail "pico2wave" "${sox}/bin/pico2wave" \
-      --replace-fail "espeak" "${espeak-classic}/bin/espeak" \
+      --replace-fail "espeak" "${lib.getExe espeak-classic}" \
       --replace-fail "aplay" "${alsa-utils}/bin/aplay" \
       --replace-fail "play" "${sox}/bin/play" \
       --replace-fail "/bin/rm" "${coreutils}/bin/rm"
diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
index d64457af38db..54b14a61e249 100644
--- a/pkgs/by-name/st/steam-unwrapped/package.nix
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/etc/udev/rules.d/
     cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
     substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
-      --replace-fail "/bin/sh" "${bash}/bin/bash"
+      --replace-fail "/bin/sh" "${lib.getExe bash}"
 
     # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
     rm $out/share/applications/steam.desktop
diff --git a/pkgs/by-name/st/stumpish/package.nix b/pkgs/by-name/st/stumpish/package.nix
index 9e0876bfd404..21b96290b845 100644
--- a/pkgs/by-name/st/stumpish/package.nix
+++ b/pkgs/by-name/st/stumpish/package.nix
@@ -29,9 +29,9 @@ stdenv.mkDerivation {
 
   patches = [
     (replaceVars ./paths.patch {
-      sed = "${gnused}/bin/sed";
-      xprop = "${xprop}/bin/xprop";
-      rlwrap = "${rlwrap}/bin/rlwrap";
+      sed = "${lib.getExe gnused}";
+      xprop = "${lib.getExe xprop}";
+      rlwrap = "${lib.getExe rlwrap}";
       tput = "${ncurses}/bin/tput";
     })
   ];
diff --git a/pkgs/by-name/st/styx/package.nix b/pkgs/by-name/st/styx/package.nix
index 3269909c1513..82bb0fe964dd 100644
--- a/pkgs/by-name/st/styx/package.nix
+++ b/pkgs/by-name/st/styx/package.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f6iA/nHpKnm3BALoQq8SzdcSzJLCFSferEf69SpgD2Y=";
   };
 
-  server = "${caddy}/bin/caddy";
-  linkcheck = "${linkchecker}/bin/linkchecker";
+  server = "${lib.getExe caddy}";
+  linkcheck = "${lib.getExe linkchecker}";
 
   nativeBuildInputs = [ asciidoctor ];
 
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 9d0662d48103..45cdb5ebb9fd 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optional hasRocksDB "storage-rocksdb";
 
   env = {
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
   }
   // lib.optionalAttrs hasRocksDB {
diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index e2c67a77aab1..eeb0b5770d8a 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     # needed for internal protobuf c wrapper library
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     PROTOC_INCLUDE = "${protobuf}/include";
 
     OPENSSL_NO_VENDOR = 1;
diff --git a/pkgs/by-name/ta/tagtime/package.nix b/pkgs/by-name/ta/tagtime/package.nix
index 3a665b9c59c0..2558e5fae198 100644
--- a/pkgs/by-name/ta/tagtime/package.nix
+++ b/pkgs/by-name/ta/tagtime/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
       --replace '"__ED__ +"' \
                 '$ENV{"EDITOR"}' \
       --replace '"__XT__"' \
-                '"${xterm}/bin/xterm"'
+                '"${lib.getExe xterm}"'
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/ta/taoup/package.nix b/pkgs/by-name/ta/taoup/package.nix
index 0e27af6a8608..e3ba6317cd41 100644
--- a/pkgs/by-name/ta/taoup/package.nix
+++ b/pkgs/by-name/ta/taoup/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
      --subst-var-by pname taoup
     substituteInPlace taoup-fortune \
       --subst-var-by out $out \
-      --replace-fail "/bin/bash" "${bash}/bin/bash"
+      --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
   dontConfigure = true;
diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index ffff761c9723..fbf666f0a4ca 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Use easytier from inputs instead
     (replaceVars ./0002-nix-use-easytier-from-nix-input.patch {
       TERRACOTTA_ET_PATH = easytier;
-      TERRACOTTA_ET_EXE = "${easytier}/bin/easytier-core";
+      TERRACOTTA_ET_EXE = "${lib.getExe easytier}";
       TERRACOTTA_ET_CLI = "${easytier}/bin/easytier-cli";
     })
   ];
diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 92f5e95af80d..faeb42d4953e 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -189,7 +189,7 @@ let
 
                 # Create a wrapper for terraform to point it to the plugins dir.
                 mkdir -p $out/bin/
-                makeWrapper "${terraform}/bin/terraform" "$out/bin/terraform" \
+                makeWrapper "${lib.getExe terraform}" "$out/bin/terraform" \
                   --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
                   --prefix PATH : "${lib.makeBinPath wrapperInputs}"
               '';
diff --git a/pkgs/by-name/tx/txt2man/package.nix b/pkgs/by-name/tx/txt2man/package.nix
index 632b75f83c43..7eac4fa89e60 100644
--- a/pkgs/by-name/tx/txt2man/package.nix
+++ b/pkgs/by-name/tx/txt2man/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     for f in bookman src2man txt2man; do
       substituteInPlace $f \
-        --replace "gawk" "${gawk}/bin/gawk" \
+        --replace "gawk" "${lib.getExe gawk}" \
         --replace "(date" "(${coreutils}/bin/date" \
         --replace "=cat" "=${coreutils}/bin/cat" \
         --replace "cat <<" "${coreutils}/bin/cat <<" \
diff --git a/pkgs/by-name/ud/udisks/package.nix b/pkgs/by-name/ud/udisks/package.nix
index e62fee1b6f25..40e911858577 100644
--- a/pkgs/by-name/ud/udisks/package.nix
+++ b/pkgs/by-name/ud/udisks/package.nix
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (replaceVars ./fix-paths.patch {
       false = "${coreutils}/bin/false";
-      mdadm = "${mdadm}/bin/mdadm";
-      sed = "${gnused}/bin/sed";
+      mdadm = "${lib.getExe mdadm}";
+      sed = "${lib.getExe gnused}";
       sh = "${bash}/bin/sh";
       sleep = "${coreutils}/bin/sleep";
       true = "${coreutils}/bin/true";
diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index 12a69b4c6fd2..f36d72194d48 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation {
     asar extract "$out/opt/${pname}/app.asar" "$out/opt/${pname}/app.asar.unpacked"
     rm           "$out/opt/${pname}/app.asar"
 
-    makeWrapper "${electron}/bin/electron" "$out/bin/${pname}" \
+    makeWrapper "${lib.getExe electron}" "$out/bin/${pname}" \
       --add-flags "$out/opt/${pname}/app.asar.unpacked" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set-default ELECTRON_IS_DEV 0 \
diff --git a/pkgs/by-name/un/unipicker/package.nix b/pkgs/by-name/un/unipicker/package.nix
index a1e15b1a96d3..6923280a3e85 100644
--- a/pkgs/by-name/un/unipicker/package.nix
+++ b/pkgs/by-name/un/unipicker/package.nix
@@ -25,10 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
   preInstall = ''
     substituteInPlace unipicker \
       --replace-fail "/etc/unipickerrc" "$out/etc/unipickerrc" \
-      --replace-fail "fzf" "${fzf}/bin/fzf"
+      --replace-fail "fzf" "${lib.getExe fzf}"
     substituteInPlace unipickerrc \
       --replace-fail "/usr/local" "$out" \
-      --replace-fail "fzf" "${fzf}/bin/fzf"
+      --replace-fail "fzf" "${lib.getExe fzf}"
   '';
 
   makeFlags = [
diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
index 6c5c4a2278b1..67666147510c 100644
--- a/pkgs/by-name/un/unix-privesc-check/package.nix
+++ b/pkgs/by-name/un/unix-privesc-check/package.nix
@@ -35,7 +35,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     unix-privesc-check = {
       scripts = [ "bin/unix-privesc-check" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = [
         gawk
         bash
diff --git a/pkgs/by-name/ur/urweb/package.nix b/pkgs/by-name/ur/urweb/package.nix
index e79a09bfda7a..00b5d4ded7e1 100644
--- a/pkgs/by-name/ur/urweb/package.nix
+++ b/pkgs/by-name/ur/urweb/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     export SQHEADER="${sqlite.dev}/include/sqlite3.h";
     export ICU_INCLUDES="-I${icu.dev}/include";
 
-    export CC="${gcc}/bin/gcc";
+    export CC="${lib.getExe gcc}";
     export CCARGS="-I$out/include \
                    -L${lib.getLib openssl}/lib \
                    -L${libmysqlclient}/lib \
diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
index 222219e48f4a..a02072147a10 100644
--- a/pkgs/by-name/va/vacuum-tube/package.nix
+++ b/pkgs/by-name/va/vacuum-tube/package.nix
@@ -57,7 +57,7 @@ buildNpmPackage rec {
     substituteInPlace $out/share/applications/VacuumTube.desktop \
       --replace-fail 'Exec=startvacuumtube' 'Exec=VacuumTube'
 
-    makeWrapper "${electron}/bin/electron" "$out/bin/VacuumTube" \
+    makeWrapper "${lib.getExe electron}" "$out/bin/VacuumTube" \
       --add-flags "$out/opt/VacuumTube/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index 45b9f505aba5..461ea670dc95 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp --preserve=mode -r ./{docs,ports,triplets,scripts,.vcpkg-root,versions,LICENSE.txt,vcpkg-bundle.json} "$out/share/vcpkg/"
 
     ${lib.optionalString doWrap ''
-      makeWrapper "${vcpkg-tool}/bin/vcpkg" "$out/bin/vcpkg" \
+      makeWrapper "${lib.getExe vcpkg-tool}" "$out/bin/vcpkg" \
         --set-default VCPKG_ROOT "$out/share/vcpkg"
     ''}
 
diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index ea676362dca3..b4db0e0cd44e 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUST_MIN_STACK = 33554432;
 
     # needed for internal protobuf c wrapper library
-    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC = "${lib.getExe protobuf}";
     RUSTONIG_SYSTEM_LIBONIG = true;
 
     # upstream forces openssl/vendored
diff --git a/pkgs/by-name/vp/vpnc-scripts/package.nix b/pkgs/by-name/vp/vpnc-scripts/package.nix
index 1bac471f4bd2..07aa561dc21a 100644
--- a/pkgs/by-name/vp/vpnc-scripts/package.nix
+++ b/pkgs/by-name/vp/vpnc-scripts/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/bin/vpnc-script \
-      --replace "/sbin/resolvconf" "${openresolv}/bin/resolvconf"
+      --replace "/sbin/resolvconf" "${lib.getExe openresolv}"
   ''
   + lib.optionalString withSystemd ''
     substituteInPlace $out/bin/vpnc-script \
diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 9014f39f8256..b21fe0ad55ba 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # we must set these so that the generated files (e.g. w3mhelp.cgi) contain
     # the correct paths.
-    PERL = "${perl}/bin/perl";
-    MAN = "${man}/bin/man";
+    PERL = "${lib.getExe perl}";
+    MAN = "${lib.getExe man}";
 
     # for w3mimgdisplay
     # see: https://bbs.archlinux.org/viewtopic.php?id=196093
diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index fe83f550b13b..d0e58445cd16 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     # landlock mode is not supported in old kernels.
     substituteInPlace src/warpinator-launch.py \
       --replace-fail '"/usr/bin/python3"' '"${pythonEnv.interpreter}"' \
-      --replace-fail "/usr/bin/bwrap" "${bubblewrap}/bin/bwrap" \
+      --replace-fail "/usr/bin/bwrap" "${lib.getExe bubblewrap}" \
       --replace-fail 'GLib.find_program_in_path("bwrap")' "True"
   '';
 
diff --git a/pkgs/by-name/wg/wgetpaste/package.nix b/pkgs/by-name/wg/wgetpaste/package.nix
index 44f2a07a39ca..0edecd41bcad 100644
--- a/pkgs/by-name/wg/wgetpaste/package.nix
+++ b/pkgs/by-name/wg/wgetpaste/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   # currently zsh-autocompletion support is not installed
 
   prePatch = ''
-    substituteInPlace wgetpaste --replace "/usr/bin/env bash" "${bash}/bin/bash"
+    substituteInPlace wgetpaste --replace "/usr/bin/env bash" "${lib.getExe bash}"
     substituteInPlace wgetpaste --replace "LC_ALL=C wget" "LC_ALL=C ${wget}/bin/wget"
   '';
 
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 9be34416db63..5ed2776625d8 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -187,18 +187,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
         ]
       } \
       --set PYTHON_PATH "${python312}/bin/python3" \
-      --set GO_PATH "${go}/bin/go" \
-      --set DENO_PATH "${deno}/bin/deno" \
-      --set NSJAIL_PATH "${nsjail}/bin/nsjail" \
-      --set FLOCK_PATH "${flock}/bin/flock" \
-      --set BASH_PATH "${bash}/bin/bash" \
-      --set POWERSHELL_PATH "${powershell}/bin/pwsh" \
-      --set BUN_PATH "${bun}/bin/bun" \
-      --set UV_PATH "${uv}/bin/uv" \
-      --set DOTNET_PATH "${dotnet-sdk_9}/bin/dotnet" \
+      --set GO_PATH "${lib.getExe go}" \
+      --set DENO_PATH "${lib.getExe deno}" \
+      --set NSJAIL_PATH "${lib.getExe nsjail}" \
+      --set FLOCK_PATH "${lib.getExe flock}" \
+      --set BASH_PATH "${lib.getExe bash}" \
+      --set POWERSHELL_PATH "${lib.getExe powershell}" \
+      --set BUN_PATH "${lib.getExe bun}" \
+      --set UV_PATH "${lib.getExe uv}" \
+      --set DOTNET_PATH "${lib.getExe dotnet-sdk_9}" \
       --set DOTNET_ROOT "${dotnet-sdk_9}/share/dotnet" \
-      --set PHP_PATH "${php}/bin/php" \
-      --set CARGO_PATH "${cargo}/bin/cargo"
+      --set PHP_PATH "${lib.getExe php}" \
+      --set CARGO_PATH "${lib.getExe cargo}"
   '';
 
   passthru.web-ui = buildNpmPackage {
diff --git a/pkgs/by-name/wm/wmderland/package.nix b/pkgs/by-name/wm/wmderland/package.nix
index e4dd6bb5b28e..e1b25b1ef21f 100644
--- a/pkgs/by-name/wm/wmderland/package.nix
+++ b/pkgs/by-name/wm/wmderland/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/util.cc \
-      --replace "notify-send" "${libnotify}/bin/notify-send"
+      --replace "notify-send" "${lib.getExe libnotify}"
   '';
 
   buildInputs = [
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index bd43465c19a9..495b9bd43e8a 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   # for dlopen-ing
   postPatch = ''
     substituteInPlace lib/libstuff/x11/xft.c --replace "libXft.so" "$(pkg-config --variable=libdir xft)/libXft.so.2"
-    substituteInPlace cmd/wmii.sh.sh --replace "\$(which which)" "${which}/bin/which"
+    substituteInPlace cmd/wmii.sh.sh --replace "\$(which which)" "${lib.getExe which}"
   '';
 
   postConfigure = ''
diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 7221f10a2aed..695dfde00615 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -60,7 +60,7 @@ let
   solutions = [
     {
       scripts = [ "bin/xdg-desktop-icon" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [ xdg-user-dirs ];
       execer = [
         "cannot:${xdg-user-dirs}/bin/xdg-user-dir"
@@ -76,7 +76,7 @@ let
 
     {
       scripts = [ "bin/xdg-desktop-menu" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [ gawk ];
       fake.external = commonFakes;
       keep."$KDE_SESSION_VERSION" = true;
@@ -85,7 +85,7 @@ let
 
     {
       scripts = [ "bin/xdg-email" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         gawk
         glib.bin
@@ -117,7 +117,7 @@ let
 
     {
       scripts = [ "bin/xdg-icon-resource" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps;
       fake.external = commonFakes;
       keep."$KDE_SESSION_VERSION" = true;
@@ -126,7 +126,7 @@ let
 
     {
       scripts = [ "bin/xdg-mime" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         file
         gawk
@@ -165,7 +165,7 @@ let
 
     {
       scripts = [ "bin/xdg-open" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         hostname
         glib.bin
@@ -205,7 +205,7 @@ let
 
     {
       scripts = [ "bin/xdg-screensaver" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         hostname
         perl
@@ -245,7 +245,7 @@ let
 
     {
       scripts = [ "bin/xdg-settings" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         jq
         "${placeholder "out"}/bin"
@@ -275,7 +275,7 @@ let
 
     {
       scripts = [ "bin/xdg-terminal" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = "${lib.getExe bash}";
       inputs = commonDeps ++ [
         bash
         glib.bin
diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 14bc7f5a0263..bdb7bf155e66 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -67,7 +67,7 @@ buildDotnetModule rec {
 
   postPatch = ''
     substituteInPlace lib/FFXIVQuickLauncher/src/XIVLauncher.Common/Game/Patch/Acquisition/Aria/AriaPatchAcquisition.cs \
-      --replace-fail 'ariaPath = "aria2c"' 'ariaPath = "${aria2}/bin/aria2c"'
+      --replace-fail 'ariaPath = "aria2c"' 'ariaPath = "${lib.getExe aria2}"'
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/xm/xmlto/package.nix b/pkgs/by-name/xm/xmlto/package.nix
index 5afdd332b3cf..24b4911fb267 100644
--- a/pkgs/by-name/xm/xmlto/package.nix
+++ b/pkgs/by-name/xm/xmlto/package.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs xmlif/test/run-test
 
     substituteInPlace "xmlto.in" \
-      --replace-fail "@XMLTO_BASH_PATH@" "${bash}/bin/bash" \
-      --replace-fail "@FIND@" "${findutils}/bin/find" \
-      --replace-fail "@GETOPT@" "${getopt}/bin/getopt" \
-      --replace-fail "@GREP@" "${gnugrep}/bin/grep" \
+      --replace-fail "@XMLTO_BASH_PATH@" "${lib.getExe bash}" \
+      --replace-fail "@FIND@" "${lib.getExe findutils}" \
+      --replace-fail "@GETOPT@" "${lib.getExe getopt}" \
+      --replace-fail "@GREP@" "${lib.getExe gnugrep}" \
       --replace-fail "@MKTEMP@" "$(type -P mktemp)" \
-      --replace-fail "@SED@" "${gnused}/bin/sed" \
+      --replace-fail "@SED@" "${lib.getExe gnused}" \
       --replace-fail "@TAIL@" "${coreutils}/bin/tail"
 
     for f in format/docbook/* xmlto.in; do
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 032735c23482..e5affb39b3c5 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -254,7 +254,7 @@ stdenv.mkDerivation {
 
     ${xcbuild}/bin/PlistBuddy $out/Applications/XQuartz.app/Contents/Info.plist <<EOF
     Add :LSEnvironment dictionary
-    Add :LSEnvironment:XQUARTZ_DEFAULT_CLIENT string "${xterm}/bin/xterm"
+    Add :LSEnvironment:XQUARTZ_DEFAULT_CLIENT string "${lib.getExe xterm}"
     Add :LSEnvironment:XQUARTZ_DEFAULT_SHELL string "${shell}"
     Add :LSEnvironment:XQUARTZ_DEFAULT_STARTX string "$defaultStartX"
     Add :LSEnvironment:FONTCONFIG_FILE string "$fontsConfPath"
@@ -271,7 +271,7 @@ stdenv.mkDerivation {
     cp ${./10-fontdir.sh} $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh
     substituteInPlace $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh \
       --subst-var-by "SYSTEM_FONTS" "${fonts}/share/X11-fonts/" \
-      --subst-var-by "XSET"         "${xset}/bin/xset"
+      --subst-var-by "XSET"         "${lib.getExe xset}"
 
     cp ${./98-user.sh} $out/etc/X11/xinit/xinitrc.d/98-user.sh
 
diff --git a/pkgs/by-name/ya/yabridge/package.nix b/pkgs/by-name/ya/yabridge/package.nix
index e5f0ee796df9..045310975fdd 100644
--- a/pkgs/by-name/ya/yabridge/package.nix
+++ b/pkgs/by-name/ya/yabridge/package.nix
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     for exe in "$out"/bin/*.exe; do
       substituteInPlace "$exe" \
-        --replace-fail 'WINELOADER="wine"' 'WINELOADER="${wine}/bin/wine"'
+        --replace-fail 'WINELOADER="wine"' 'WINELOADER="${lib.getExe wine}"'
     done
   '';
 
diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index f4bc3c210871..0d52c0207d60 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -96,7 +96,7 @@ stdenvNoCC.mkDerivation rec {
 
     install -Dm755 "$src/templates/yandex-music.sh" "$out/bin/yandex-music"
     substituteInPlace "$out/bin/yandex-music"                                  \
-      --replace-fail "%electron_path%" "${electron}/bin/electron"              \
+      --replace-fail "%electron_path%" "${lib.getExe electron}"              \
       --replace-fail "%asar_path%" "$out/share/nodejs/yandex-music.asar"
 
     wrapProgram "$out/bin/yandex-music"                                        \
diff --git a/pkgs/by-name/yd/ydotool/package.nix b/pkgs/by-name/yd/ydotool/package.nix
index dfa24842a6da..638928ee1195 100644
--- a/pkgs/by-name/yd/ydotool/package.nix
+++ b/pkgs/by-name/yd/ydotool/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Daemon/ydotoold.c \
-      --replace "/usr/bin/xinput" "${xinput}/bin/xinput"
+      --replace "/usr/bin/xinput" "${lib.getExe xinput}"
     substituteInPlace Daemon/ydotool.service.in \
       --replace "/usr/bin/kill" "${util-linux}/bin/kill"
   '';
diff --git a/pkgs/by-name/yo/you-get/package.nix b/pkgs/by-name/yo/you-get/package.nix
index 379cdbe805ea..432e635a7744 100644
--- a/pkgs/by-name/yo/you-get/package.nix
+++ b/pkgs/by-name/yo/you-get/package.nix
@@ -23,8 +23,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   patches = [
     (replaceVars ./ffmpeg-path.patch {
-      ffmpeg = "${lib.getBin ffmpeg}/bin/ffmpeg";
-      ffprobe = "${lib.getBin ffmpeg}/bin/ffmpeg";
+      ffmpeg = "${lib.getExe ffmpeg}";
+      ffprobe = "${lib.getExe ffmpeg}";
       version = lib.getVersion ffmpeg;
     })
   ];
diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
index 7139d3930576..a00d763c45c7 100644
--- a/pkgs/by-name/ze/zenmap/package.nix
+++ b/pkgs/by-name/ze/zenmap/package.nix
@@ -59,7 +59,7 @@ python3Packages.buildPythonApplication {
         --replace-fail 'COMMAND="zenmap"' \
                       'COMMAND="'"$out/bin/zenmap"'"' \
         --replace-fail 'xterm' \
-                      '"${xterm}/bin/xterm"'
+                      '"${lib.getExe xterm}"'
   '';
 
   checkPhase = ''
diff --git a/pkgs/by-name/ze/zeronsd/package.nix b/pkgs/by-name/ze/zeronsd/package.nix
index 78615c62c7c7..020c1216ba7f 100644
--- a/pkgs/by-name/ze/zeronsd/package.nix
+++ b/pkgs/by-name/ze/zeronsd/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
 
-  env.RUSTFMT = "${rustfmt}/bin/rustfmt";
+  env.RUSTFMT = "${lib.getExe rustfmt}";
 
   # Integration tests try to access the ZeroTier API which requires an API token.
   # https://github.com/zerotier/zeronsd/blob/v0.5.2/tests/service/network.rs#L10
diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index a9d4f05b095a..fdd78849dc70 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -85,7 +85,7 @@ let
 
   user = "zoneminder";
   dirName = "zoneminder";
-  perlBin = "${perl}/bin/perl";
+  perlBin = "${lib.getExe perl}";
 
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index a9c71b308d18..53989372f49b 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = lib.optionalString withFzf ''
     substituteInPlace src/util.rs \
-      --replace '"fzf"' '"${fzf}/bin/fzf"'
+      --replace '"fzf"' '"${lib.getExe fzf}"'
   '';
 
   cargoHash = "sha256-5Be/eIMn3JurFIhoPK6B5L054lLPek9CR93zTJzJS6w=";
diff --git a/pkgs/by-name/zs/zs-apc-spdu-ctl/package.nix b/pkgs/by-name/zs/zs-apc-spdu-ctl/package.nix
index 8e3d17ef417a..5a97541a9ee9 100644
--- a/pkgs/by-name/zs/zs-apc-spdu-ctl/package.nix
+++ b/pkgs/by-name/zs/zs-apc-spdu-ctl/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/confent.cxx \
-      --replace /usr/sbin/fping "${fping}/bin/fping"
+      --replace /usr/sbin/fping "${lib.getExe fping}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
index d1b7c03b4623..49fd1a3e53e1 100644
--- a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
+++ b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./gitstatusd.patch {
-      gitstatusdPath = "${gitstatus}/bin/gitstatusd";
+      gitstatusdPath = "${lib.getExe gitstatus}";
     })
   ];
 
diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
index 6d9dc0cb694c..b1b02d21bc26 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/default.nix
+++ b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Make typelibs available in the extension
     (replaceVars ./fix-paths.patch {
       gapplication = "${glib.bin}/bin/gapplication";
-      gjs = "${gjs}/bin/gjs";
+      gjs = "${lib.getExe gjs}";
       # Replaced in postPatch
       typelibPath = null;
     })
diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 8b8621c617ac..f4da18609e25 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     for file in */main.js; do
-      substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
+      substituteInPlace $file --replace "gjs" "${lib.getExe gjs}"
     done
   '';
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
index ff39feb4a5fe..abbb4025e10f 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      bc = "${bc}/bin/bc";
+      bc = "${lib.getExe bc}";
     })
   ];
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
index 1b46cc77d67f..30424a01f764 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      gkbd_keyboard_display = "${libgnomekbd}/bin/gkbd-keyboard-display";
+      gkbd_keyboard_display = "${lib.getExe libgnomekbd}";
     })
   ];
 
diff --git a/pkgs/development/compilers/llvm/common/flang/tests.nix b/pkgs/development/compilers/llvm/common/flang/tests.nix
index 4c195b9b27ff..621d96bd219a 100644
--- a/pkgs/development/compilers/llvm/common/flang/tests.nix
+++ b/pkgs/development/compilers/llvm/common/flang/tests.nix
@@ -1,9 +1,10 @@
 {
+  lib,
   runCommand,
   flang,
 }:
 let
-  flangExe = "${flang}/bin/flang";
+  flangExe = "${lib.getExe flang}";
   writeHello = ''
     cat > hello.f90 <<'EOF'
     program hello
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 70d7bafd4fdf..4ebda90c3a60 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (
       (lib.cmakeBool "LLDB_INCLUDE_TESTS" finalAttrs.finalPackage.doCheck)
       (lib.cmakeBool "LLVM_ENABLE_RTTI" false)
       (lib.cmakeFeature "Clang_DIR" "${lib.getDev libclang}/lib/cmake")
-      (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/lit")
+      (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lib.getExe lit}")
       (lib.cmakeFeature "CLANG_RESOURCE_DIR" "../../../../${lib.getLib libclang}")
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index fad38fd45b47..ab01186db380 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -207,7 +207,7 @@ stdenv.mkDerivation {
     fi
 
     substituteInPlace ./platforms/unix/config/configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
+      --replace "/usr/bin/file" "${lib.getExe file}"
     cd ./"build.$vmBuild"/squeak.cog.spur/build
     substituteInPlace ./mvm \
       --replace 'read a' 'a=y' \
diff --git a/pkgs/development/libraries/bashup-events/generic.nix b/pkgs/development/libraries/bashup-events/generic.nix
index 8c058bc7d375..702d508f507a 100644
--- a/pkgs/development/libraries/bashup-events/generic.nix
+++ b/pkgs/development/libraries/bashup-events/generic.nix
@@ -71,7 +71,7 @@ resholve.mkDerivation {
   nativeInstallCheckInputs = [ bash ];
   installCheckPhase = ''
     runHook preInstallCheck
-    ${installCheck "${bash}/bin/bash"}
+    ${installCheck "${lib.getExe bash}"}
     runHook postInstallCheck
   '';
 
diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
index a2cc8aaffe69..99bec063ede7 100644
--- a/pkgs/development/misc/resholve/test.nix
+++ b/pkgs/development/misc/resholve/test.nix
@@ -177,7 +177,7 @@ rec {
       install conjure.sh $out/bin/conjure.sh
       ${resholve.phraseSolution "conjure" {
         scripts = [ "bin/conjure.sh" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bash}";
         inputs = [ module1 ];
         fake = {
           external = [
@@ -221,7 +221,7 @@ rec {
     PKG_PARSED = "${lib.makeBinPath parsed_packages}";
 
     # explicit interpreter for demo suite; maybe some better way...
-    INTERP = "${bash}/bin/bash";
+    INTERP = "${lib.getExe bash}";
 
     checkPhase = ''
       echo removing parse tests matching no${stdenv.buildPlatform.uname.system}
@@ -252,7 +252,7 @@ rec {
     resholve.writeScript "resholved-script"
       {
         inputs = [ file ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bash}";
       }
       ''
         echo "Hello"
@@ -262,7 +262,7 @@ rec {
     resholve.writeScriptBin "resholved-script-bin"
       {
         inputs = [ file ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bash}";
       }
       ''
         echo "Hello"
diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
index 4843214d7c97..0c942c2d8680 100644
--- a/pkgs/development/php-packages/gnupg/default.nix
+++ b/pkgs/development/php-packages/gnupg/default.nix
@@ -38,10 +38,10 @@ buildPecl {
       --replace-fail 'run-tests.php' 'run-tests.php -q --offline'
     substituteInPlace tests/gnupg_res_init_file_name.phpt \
       --replace-fail '/usr/bin/gpg' '${gnupg}/bin/gpg' \
-      --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${gnupg}/bin/gpg")})'
+      --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${lib.getExe gnupg}")})'
     substituteInPlace tests/gnupg_oo_init_file_name.phpt \
       --replace-fail '/usr/bin/gpg' '${gnupg}/bin/gpg' \
-      --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${gnupg}/bin/gpg")})'
+      --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${lib.getExe gnupg}")})'
     # Suppress warnings from unlinking socket files that gpg-agent may have
     # already removed during shutdown (TOCTOU race in cleanup code).
     substituteInPlace tests/gnupgt.inc \
diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index 6c18d2b35da6..482ac3d9742c 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace lib/ClusterShell/Worker/Ssh.py \
-      --replace-fail '"ssh"' '"${openssh}/bin/ssh"' \
+      --replace-fail '"ssh"' '"${lib.getExe openssh}"' \
       --replace-fail '"scp"' '"${openssh}/bin/scp"'
 
     substituteInPlace lib/ClusterShell/Worker/fastsubprocess.py \
diff --git a/pkgs/development/python-modules/cram/default.nix b/pkgs/development/python-modules/cram/default.nix
index a56a39f6caa5..cab969a2903c 100644
--- a/pkgs/development/python-modules/cram/default.nix
+++ b/pkgs/development/python-modules/cram/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   postPatch = ''
     patchShebangs scripts/cram
     substituteInPlace tests/test.t \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace "/bin/bash" "${lib.getExe bash}"
   '';
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
index 21deeddc5e7f..6817d038067c 100644
--- a/pkgs/development/python-modules/disnake/default.nix
+++ b/pkgs/development/python-modules/disnake/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     substituteInPlace "disnake/opus.py" \
       --replace-fail 'ctypes.util.find_library("opus")' "'${libopus}/lib/libopus.so.0'"
     substituteInPlace "disnake/player.py" \
-      --replace-fail 'executable: str = "ffmpeg"' 'executable: str="${ffmpeg}/bin/ffmpeg"'
+      --replace-fail 'executable: str = "ffmpeg"' 'executable: str="${lib.getExe ffmpeg}"'
   '';
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
index ea48b805e07f..f282894bc9f6 100644
--- a/pkgs/development/python-modules/dragonfly/default.nix
+++ b/pkgs/development/python-modules/dragonfly/default.nix
@@ -36,11 +36,11 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace dragonfly/actions/keyboard/_x11_xdotool.py \
-      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${lib.getExe xdotool}"'
     substituteInPlace dragonfly/windows/x11_window.py \
-      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
-      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xprop}/bin/xprop"' \
-      --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${lib.getExe xdotool}"' \
+      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${lib.getExe xprop}"' \
+      --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${lib.getExe wmctrl}"'
   '';
 
   pythonRemoveDeps = [ "lark-parser" ];
diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
index 11c84b0f0e7a..131f1bbbfeb8 100644
--- a/pkgs/development/python-modules/git-annex-adapter/default.nix
+++ b/pkgs/development/python-modules/git-annex-adapter/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
       hash = "sha256-UcRTKzD3sbXGIuxj4JzZDnvjTYyWVkfeWgKiZ1rAlus=";
     })
     (replaceVars ./git-annex-path.patch {
-      gitAnnex = "${git-annex}/bin/git-annex";
+      gitAnnex = "${lib.getExe git-annex}";
     })
   ];
 
diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
index 31f2f3a79e20..cab5c1b8f783 100644
--- a/pkgs/development/python-modules/gotify/default.nix
+++ b/pkgs/development/python-modules/gotify/default.nix
@@ -39,10 +39,10 @@ buildPythonPackage rec {
 
   # tests require gotify-server to be located in ./tests/test-server/gotify-linux-{arch}
   postPatch = ''
-    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-386
-    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-amd64
-    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-arm-7
-    ln -s "${gotify-server}/bin/server" ./tests/test-server/gotify-linux-arm64
+    ln -s "${lib.getExe gotify-server}" ./tests/test-server/gotify-linux-386
+    ln -s "${lib.getExe gotify-server}" ./tests/test-server/gotify-linux-amd64
+    ln -s "${lib.getExe gotify-server}" ./tests/test-server/gotify-linux-arm-7
+    ln -s "${lib.getExe gotify-server}" ./tests/test-server/gotify-linux-arm64
   '';
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index f29ad6291e50..4fda28802b1d 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
       --replace-fail 'build-backend = "build_dist"' '# build-backend = "build_dist"'
 
     substituteInPlace iterfzf/test_iterfzf.py \
-      --replace-fail 'executable="fzf"' 'executable="${fzf}/bin/fzf"'
+      --replace-fail 'executable="fzf"' 'executable="${lib.getExe fzf}"'
   '';
 
   build-system = [
diff --git a/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix b/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix
index d3be950a578d..aca6e90d66bb 100644
--- a/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix
+++ b/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace systemdspawner/systemdspawner.py \
-      --replace-fail "/bin/bash" "${bash}/bin/bash"
+      --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
index f7b3e266675e..b43276b11580 100644
--- a/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace src/mkdocs_git_authors_plugin/git/command.py \
-      --replace-fail 'args = ["git"]' 'args = ["${gitMinimal}/bin/git"]'
+      --replace-fail 'args = ["git"]' 'args = ["${lib.getExe gitMinimal}"]'
   '';
 
   build-system = [
diff --git a/pkgs/development/python-modules/netmap/default.nix b/pkgs/development/python-modules/netmap/default.nix
index f0e3e2f94411..d671efdf797e 100644
--- a/pkgs/development/python-modules/netmap/default.nix
+++ b/pkgs/development/python-modules/netmap/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   patches = [
     (replaceVars ./nmap-path.patch {
-      nmap = "${lib.getBin nmap}/bin/nmap";
+      nmap = "${lib.getExe nmap}";
     })
   ];
 
diff --git a/pkgs/development/python-modules/nextcord/default.nix b/pkgs/development/python-modules/nextcord/default.nix
index b9a4074db409..c8081657bc03 100644
--- a/pkgs/development/python-modules/nextcord/default.nix
+++ b/pkgs/development/python-modules/nextcord/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./paths.patch {
-      ffmpeg = "${ffmpeg}/bin/ffmpeg";
+      ffmpeg = "${lib.getExe ffmpeg}";
       libopus = "${libopus}/lib/libopus${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
diff --git a/pkgs/development/python-modules/nodeenv/default.nix b/pkgs/development/python-modules/nodeenv/default.nix
index 45a3a3b5b072..624c7e69b960 100644
--- a/pkgs/development/python-modules/nodeenv/default.nix
+++ b/pkgs/development/python-modules/nodeenv/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   preFixup = ''
     substituteInPlace $out/${python.sitePackages}/nodeenv.py \
-      --replace '["which", candidate]' '["${lib.getBin which}/bin/which", candidate]'
+      --replace '["which", candidate]' '["${lib.getExe which}", candidate]'
   '';
 
   pythonImportsCheck = [ "nodeenv" ];
diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index 6927b2754871..96fc7be7157e 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -33,13 +33,13 @@ buildPythonPackage rec {
       # hardcode paths to aplay and notify-send
       (replaceVars ./linux-paths.patch {
         aplay = "${alsa-utils}/bin/aplay";
-        notifysend = "${libnotify}/bin/notify-send";
+        notifysend = "${lib.getExe libnotify}";
       })
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # hardcode path to which
       (replaceVars ./darwin-paths.patch {
-        which = "${which}/bin/which";
+        which = "${lib.getExe which}";
       })
     ];
 
diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
index 204fc7c1c33a..d2f7595ec207 100644
--- a/pkgs/development/python-modules/oslo-concurrency/default.nix
+++ b/pkgs/development/python-modules/oslo-concurrency/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
 
     substituteInPlace oslo_concurrency/tests/unit/test_processutils.py \
       --replace-fail "/usr" "" \
-      --replace-fail "/bin/bash" "${bash}/bin/bash" \
+      --replace-fail "/bin/bash" "${lib.getExe bash}" \
       --replace-fail "/bin/true" "${coreutils}/bin/true" \
       --replace-fail "/bin/env" "${coreutils}/bin/env"
 
diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
index fc5fd66794e6..1c3be302b571 100644
--- a/pkgs/development/python-modules/pycoin/default.nix
+++ b/pkgs/development/python-modules/pycoin/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ setuptools ];
 
   postPatch = ''
-    substituteInPlace ./pycoin/cmds/tx.py --replace '"gpg"' '"${gnupg}/bin/gpg"'
+    substituteInPlace ./pycoin/cmds/tx.py --replace '"gpg"' '"${lib.getExe gnupg}"'
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 7fa4d11ca3ad..f1f37daf354e 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -31,7 +31,7 @@ let
 
     patches = [
       (replaceVars ./paths.patch {
-        git = "${lib.getBin git}/bin/git";
+        git = "${lib.getExe git}";
       })
       ./pytest-9.1-compat.patch
       ./setuptools-82-compat.patch
diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
index 06ffa030c884..09cbbff11803 100644
--- a/pkgs/development/python-modules/pypandoc/default.nix
+++ b/pkgs/development/python-modules/pypandoc/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./static-pandoc-path.patch {
-      pandoc = "${lib.getBin pandoc}/bin/pandoc";
+      pandoc = "${lib.getExe pandoc}";
       pandocVersion = pandoc.version;
     })
     ./skip-tests.patch
diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index 0469de579126..56e68c0b4f1f 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -32,11 +32,11 @@ buildPythonPackage (finalAttrs: {
   # Set absolute nix store paths to the executables that pypass uses
   patches = [
     (replaceVars ./mark-executables.patch {
-      git_exec = "${gitMinimal}/bin/git";
-      grep_exec = "${gnugrep}/bin/grep";
+      git_exec = "${lib.getExe gitMinimal}";
+      grep_exec = "${lib.getExe gnugrep}";
       gpg_exec = "${gnupg}/bin/gpg2";
-      tree_exec = "${tree}/bin/tree";
-      xclip_exec = "${xclip}/bin/xclip";
+      tree_exec = "${lib.getExe tree}";
+      xclip_exec = "${lib.getExe xclip}";
     })
   ];
 
diff --git a/pkgs/development/python-modules/pysmart/default.nix b/pkgs/development/python-modules/pysmart/default.nix
index 19c133de0789..d5c00904825b 100644
--- a/pkgs/development/python-modules/pysmart/default.nix
+++ b/pkgs/development/python-modules/pysmart/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pySMART/utils.py \
-      --replace "which('smartctl')" '"${smartmontools}/bin/smartctl"'
+      --replace "which('smartctl')" '"${lib.getExe smartmontools}"'
   '';
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index c632df213f6d..839e8e9a682a 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "build_cmd = [sys.executable, build_skia_py, build_dir]" \
-        'build_cmd = [sys.executable, build_skia_py, "--no-fetch-gn", "--no-virtualenv", "--gn-path", "${gn}/bin/gn", build_dir]'
+        'build_cmd = [sys.executable, build_skia_py, "--no-fetch-gn", "--no-virtualenv", "--gn-path", "${lib.getExe gn}", build_dir]'
   '';
 
   build-system = [
diff --git a/pkgs/development/python-modules/unstructured-api-tools/default.nix b/pkgs/development/python-modules/unstructured-api-tools/default.nix
index 991a7986a8c0..c6480e050cf6 100644
--- a/pkgs/development/python-modules/unstructured-api-tools/default.nix
+++ b/pkgs/development/python-modules/unstructured-api-tools/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage {
   # preCheck = ''
   #   substituteInPlace Makefile \
   #     --replace "PYTHONPATH=." "" \
-  #     --replace "mypy" "${mypy}/bin/mypy"
+  #     --replace "mypy" "${lib.getExe mypy}"
   #   make generate-test-api
   # '';
 
diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index 22cbb09fd533..ec1e95917b7f 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./jq-path.patch {
-      jq = "${lib.getBin jq}/bin/jq";
+      jq = "${lib.getExe jq}";
     })
   ];
 
diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 16665d03f019..0aee5ffcf7c5 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -36,7 +36,7 @@ runCommand (radian.name + "-wrapper")
   }
   (
     ''
-      makeWrapper "${radian}/bin/radian" "$out/bin/radian" \
+      makeWrapper "${lib.getExe radian}" "$out/bin/radian" \
         --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
     ''
     + lib.optionalString wrapR ''
diff --git a/pkgs/development/rocm-modules/hipcc/default.nix b/pkgs/development/rocm-modules/hipcc/default.nix
index e69dbf9f7ef7..6fa908817470 100644
--- a/pkgs/development/rocm-modules/hipcc/default.nix
+++ b/pkgs/development/rocm-modules/hipcc/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/hipBin_amd.h \
-      --replace-fail "/usr/bin/lsb_release" "${lsb-release}/bin/lsb_release"
+      --replace-fail "/usr/bin/lsb_release" "${lib.getExe lsb-release}"
   '';
 
   postInstall = ''
diff --git a/pkgs/development/rocm-modules/hipfort/default.nix b/pkgs/development/rocm-modules/hipfort/default.nix
index 72519db7b045..3f2779572068 100644
--- a/pkgs/development/rocm-modules/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/hipfort/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "HIPFORT_COMPILER" "${gfortran}/bin/gfortran")
+    (lib.cmakeFeature "HIPFORT_COMPILER" "${lib.getExe gfortran}")
     (lib.cmakeFeature "HIPFORT_AR" "${gfortran.cc}/bin/gcc-ar")
     (lib.cmakeFeature "HIPFORT_RANLIB" "${gfortran.cc}/bin/gcc-ranlib")
     # Manually define CMAKE_INSTALL_<DIR>
diff --git a/pkgs/development/rocm-modules/rocblas/default.nix b/pkgs/development/rocm-modules/rocblas/default.nix
index 0e9d0485a2c6..9836fa973411 100644
--- a/pkgs/development/rocm-modules/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/rocblas/default.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "Boost_INCLUDE_DIR" "${lib.getDev boost}/include") # msgpack FindBoost fails to find boost
     (lib.cmakeFeature "CMAKE_EXECUTE_PROCESS_COMMAND_ECHO" "STDERR")
-    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getBin gfortran}/bin/gfortran")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getExe gfortran}")
     (lib.cmakeFeature "CMAKE_Fortran_COMPILER_AR" "${lib.getBin gfortran}/bin/ar")
     (lib.cmakeFeature "CMAKE_Fortran_COMPILER_RANLIB" "${lib.getBin gfortran}/bin/ranlib")
     (lib.cmakeFeature "python" "python3")
diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index 8b0d38d5388e..5f61df2aa95e 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -109,7 +109,7 @@ rec {
     in
     ''
       ${genStubsScript} \
-        "${ruby}/bin/ruby" \
+        "${lib.getExe ruby}" \
         "${confFiles}/Gemfile" \
         "$out/${ruby.gemPath}" \
         "${bundler}/${ruby.gemPath}/gems/bundler-${bundler.version}" \
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index e1a1937df9c2..83dd8b2d708b 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -574,7 +574,7 @@ in
     dontBuild = false;
     postPatch = ''
       substituteInPlace bin/gollum \
-        --replace "/usr/bin/env -S ruby" "${ruby}/bin/ruby"
+        --replace "/usr/bin/env -S ruby" "${lib.getExe ruby}"
     '';
   };
 
diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
index 2ec0dc78538f..c54e88f3446d 100644
--- a/pkgs/development/tools/database/indradb/default.nix
+++ b/pkgs/development/tools/database/indradb/default.nix
@@ -35,7 +35,7 @@ in
 
     buildAndTestSubdir = "server";
 
-    env.PROTOC = "${protobuf}/bin/protoc";
+    env.PROTOC = "${lib.getExe protobuf}";
 
     nativeBuildInputs = [
       rustfmt
@@ -54,7 +54,7 @@ in
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";
 
-    env.PROTOC = "${protobuf}/bin/protoc";
+    env.PROTOC = "${lib.getExe protobuf}";
 
     nativeBuildInputs = [
       rustfmt
diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index f5a0641f840b..cd214df14c82 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -73,14 +73,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Hardcode paths
     (replaceVars ./fix-paths.patch {
-      brz = "${breezy}/bin/brz";
+      brz = "${lib.getExe breezy}";
       cp = "${coreutils}/bin/cp";
       patch = "${patch}/bin/patch";
-      tar = "${gnutar}/bin/tar";
+      tar = "${lib.getExe gnutar}";
       bsdunzip = "${libarchive}/bin/bsdunzip";
       rpm2cpio = "${rpm}/bin/rpm2cpio";
-      cpio = "${cpio}/bin/cpio";
-      git = "${gitMinimal}/bin/git";
+      cpio = "${lib.getExe cpio}";
+      git = "${lib.getExe gitMinimal}";
       rofilesfuse = "${ostree}/bin/rofiles-fuse";
       strip = "${binutils}/bin/strip";
       eustrip = "${elfutils}/bin/eu-strip";
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index b8b250bcb330..233ab8a8d07b 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -76,8 +76,8 @@ buildDunePackage {
     in
     [
       (replaceVars (if old-patch then ./fix-paths.patch else ./fix-paths2.patch) {
-        dot-merlin-reader = "${dot-merlin-reader}/bin/dot-merlin-reader";
-        dune = "${dune}/bin/dune";
+        dot-merlin-reader = "${lib.getExe dot-merlin-reader}";
+        dune = "${lib.getExe dune}";
       })
     ];
 
diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
index 797c2dbdd71e..a50935904500 100644
--- a/pkgs/development/tools/ocaml/merlin/default.nix
+++ b/pkgs/development/tools/ocaml/merlin/default.nix
@@ -26,8 +26,8 @@ buildDunePackage rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      dot-merlin-reader = "${dot-merlin-reader}/bin/dot-merlin-reader";
-      dune = "${dune_2}/bin/dune";
+      dot-merlin-reader = "${lib.getExe dot-merlin-reader}";
+      dune = "${lib.getExe dune_2}";
     })
     # https://github.com/ocaml/merlin/pull/1798
     (fetchpatch {
diff --git a/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix b/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
index 79ae5c8b30a9..f66fc0741c42 100644
--- a/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
+++ b/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   replaceVars,
   ghostscript,
@@ -10,7 +11,7 @@ mkKdeDerivation {
     # Hardcode patches to Ghostscript so PDF thumbnails work OOTB.
     # Intentionally not doing the same for dvips because TeX is big.
     (replaceVars ./gs-paths.patch {
-      gs = "${ghostscript}/bin/gs";
+      gs = "${lib.getExe ghostscript}";
     })
   ];
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index eb62b5df2a29..7f96da7d5871 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -65,7 +65,7 @@ bootBash.runCommand "${pname}-${version}"
       derivationWithMeta (
         {
           inherit name buildCommand;
-          builder = "${bash}/bin/bash";
+          builder = "${lib.getExe bash}";
           args = [
             "-e"
             (builtins.toFile "bash-builder.sh" ''
@@ -86,7 +86,7 @@ bootBash.runCommand "${pname}-${version}"
           ];
           passAsFile = [ "buildCommand" ];
 
-          SHELL = "${bash}/bin/bash";
+          SHELL = "${lib.getExe bash}";
           PATH =
             if !env ? nativeBuildInputs then
               defaultBinPath
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 31541a0eca4b..073ae1102d8f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -574,7 +574,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "setfont-path" "${kbd}/bin/setfont")
   ]
   ++ lib.optionals withKexectools [
-    (lib.mesonOption "kexec-path" "${kexec-tools}/bin/kexec")
+    (lib.mesonOption "kexec-path" "${lib.getExe kexec-tools}")
   ]
   ++ lib.optionals withKmod [
     (lib.mesonOption "kmod-path" "${kmod}/bin/kmod")
diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 37d7f43fc931..2605d589aa7c 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     for module in "vmmon-only" "vmnet-only"; do
       substituteInPlace "./$module/Makefile" \
         --replace '/lib/modules/' "${kernel.dev}/lib/modules/" \
-        --replace /bin/grep "${gnugrep}/bin/grep"
+        --replace /bin/grep "${lib.getExe gnugrep}"
     done
   '';
 
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
index b55c6a2d681c..fbcb1581dcc0 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs check_smartmon.py
     substituteInPlace check_smartmon.py \
-      --replace-fail '"/usr/sbin/smartctl"' '"${smartmontools}/bin/smartctl"'
+      --replace-fail '"/usr/sbin/smartctl"' '"${lib.getExe smartmontools}"'
   '';
 
   installPhase = ''
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 9d2215e2be96..be292d7d7af3 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -302,7 +302,7 @@ stdenv'.mkDerivation (finalAttrs: {
   }
   // lib.optionalAttrs perlSupport { PERL = lib.getExe perl; }
   // lib.optionalAttrs pythonSupport { PYTHON = lib.getExe python3; }
-  // lib.optionalAttrs tclSupport { TCLSH = "${lib.getBin tcl}/bin/tclsh"; };
+  // lib.optionalAttrs tclSupport { TCLSH = "${lib.getExe tcl}"; };
 
   configureFlags =
     let
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index a9575ea9bb62..eec78b570d5c 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -95,7 +95,7 @@ if minbootSupported then
             libc
             ;
           bintools = minimal-bootstrap.binutils-static;
-          runtimeShell = "${minimal-bootstrap.bash}/bin/bash";
+          runtimeShell = "${lib.getExe minimal-bootstrap.bash}";
         };
         coreutils = minimal-bootstrap.coreutils-static;
         gnugrep = minimal-bootstrap.gnugrep-static;
diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 00d246ed7444..9184e3be9178 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -12,7 +12,7 @@
 }:
 let
   # This is the tool OTEL uses to build their distributions.
-  builder = "${opentelemetry-collector-builder}/bin/ocb";
+  builder = "${lib.getExe opentelemetry-collector-builder}";
 
   # Keep the version in sync with the builder.
   version = "0.155.0";
diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
index 6553e00a016a..2a537d9f348b 100644
--- a/pkgs/tools/misc/tdarr/common.nix
+++ b/pkgs/tools/misc/tdarr/common.nix
@@ -82,7 +82,7 @@ let
       ''_cfg="$rootDataPath/configs/${componentName}_Config.json"; if [ -f "$_cfg" ]; then grep -q ffprobePath "$_cfg" || sed -i '1s/{/{"ffprobePath":"",/' "$_cfg"; else printf '{"ffprobePath":""}' > "$_cfg"; fi''
       "--set-default"
       "ffmpegPath"
-      "${jellyfin-ffmpeg}/bin/ffmpeg"
+      "${lib.getExe jellyfin-ffmpeg}"
       "--set-default"
       "ffprobePath"
       "${jellyfin-ffmpeg}/bin/ffprobe"
@@ -91,13 +91,13 @@ let
       "${mkvtoolnix}/bin/mkvpropedit"
       "--set-default"
       "ccextractorPath"
-      "${ccextractor}/bin/ccextractor"
+      "${lib.getExe ccextractor}"
     ]
     # ! Handbrake is currently marked as broken on darwin
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       "--set-default"
       "handbrakePath"
-      "${handbrake}/bin/HandBrakeCLI"
+      "${lib.getExe handbrake}"
     ]
   );
 in
diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 084a511858a9..370c8d4f30f6 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -417,7 +417,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "dtrace-probes" withDtrace)
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
+    (lib.mesonOption "sandbox-shell" "${lib.getExe busybox-sandbox-shell}")
   ]
   ++
     lib.optionals
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index 91ca3a7510d7..2bb3bc5b63aa 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -30,7 +30,7 @@
     || (lib.versionAtLeast version "2.35pre" && stdenv.hostPlatform.isFreeBSD),
   sandboxShell ?
     if stdenv.hostPlatform.isLinux then
-      "${busybox-sandbox-shell}/bin/busybox"
+      "${lib.getExe busybox-sandbox-shell}"
     else if stdenv.hostPlatform.isFreeBSD then
       "${pkgsStatic.bash}/bin/bash"
     else
diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 26c394b75fed..50af3ba18052 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -109,11 +109,11 @@ let
       # Replace LLVM_BINDIR with a non-existing path to give a hard error when it's used.
       substituteInPlace src/afl-cc.c \
         --replace-fail "CLANGPP_BIN" '"${clang}/bin/clang++"' \
-        --replace-fail "CLANG_BIN" '"${clang}/bin/clang"' \
-        --replace-fail '"gcc"' '"${gcc}/bin/gcc"' \
+        --replace-fail "CLANG_BIN" '"${lib.getExe clang}"' \
+        --replace-fail '"gcc"' '"${lib.getExe gcc}"' \
         --replace-fail '"g++"' '"${gcc}/bin/g++"' \
         --replace-fail 'getenv("AFL_PATH")' "(getenv(\"AFL_PATH\") ? getenv(\"AFL_PATH\") : \"$out/lib/afl\")" \
-        --replace-fail '#ifndef "${clang}/bin/clang"' '#ifndef CLANG_BIN'
+        --replace-fail '#ifndef "${lib.getExe clang}"' '#ifndef CLANG_BIN'
 
       substituteInPlace src/afl-ld-lto.c \
         --replace-fail 'LLVM_BINDIR' '"/nixpkgs-patched-does-not-exist"'
@@ -124,7 +124,7 @@ let
         --replace-fail 'LLVM_BINDIR = ' 'LLVM_BINDIR = ${clang}/bin/'
 
       substituteInPlace GNUmakefile.llvm \
-        --replace-fail "\$(LLVM_BINDIR)/clang" "${clang}/bin/clang"
+        --replace-fail "\$(LLVM_BINDIR)/clang" "${lib.getExe clang}"
     ''
     + lib.optionalString withNyx ''
       patchShebangs nyx_mode/build_nyx_support.sh
