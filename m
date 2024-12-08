From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/xen: move Xen-related files to the xen/ subdirectory
Date: Sun, 08 Dec 2024 22:33:39 +0000
Message-ID: <363388.patch.656ef1aecbd2@nixpkgs.nixlore.dev>
In-Reply-To: <363388@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388/commits/656ef1aecbd2f7cd3dd3a9ddbea5d0569bd7630c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/module-list.nix                 |   2 +-
 .../virtualisation/xen-boot-builder.sh        | 187 ----
 nixos/modules/virtualisation/xen-dom0.nix     | 943 ------------------
 nixos/modules/virtualisation/xen-domU.nix     |  23 -
 .../virtualisation/xen/boot-builder.sh        | 186 ++++
 nixos/modules/virtualisation/xen/dom0.nix     | 943 ++++++++++++++++++
 nixos/modules/virtualisation/xen/domU.nix     |  23 +
 7 files changed, 1153 insertions(+), 1154 deletions(-)
 delete mode 100755 nixos/modules/virtualisation/xen-boot-builder.sh
 delete mode 100644 nixos/modules/virtualisation/xen-dom0.nix
 delete mode 100644 nixos/modules/virtualisation/xen-domU.nix
 create mode 100755 nixos/modules/virtualisation/xen/boot-builder.sh
 create mode 100644 nixos/modules/virtualisation/xen/dom0.nix
 create mode 100644 nixos/modules/virtualisation/xen/domU.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa3ccdd558ed..0f21c7559dd2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1975,7 +1975,7 @@
   ./virtualisation/waagent.nix
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
-  ./virtualisation/xen-dom0.nix
+  ./virtualisation/xen/dom0.nix
   # keep-sorted end
   {
     documentation.nixos.extraModules = [
diff --git a/nixos/modules/virtualisation/xen-boot-builder.sh b/nixos/modules/virtualisation/xen-boot-builder.sh
deleted file mode 100755
index 3fe689297864..000000000000
--- a/nixos/modules/virtualisation/xen-boot-builder.sh
+++ /dev/null
@@ -1,187 +0,0 @@
-# This script is called by ./xen-dom0.nix to create the Xen boot entries.
-# shellcheck shell=bash
-
-export LC_ALL=C
-
-# Handle input argument and exit if the flag is invalid. See virtualisation.xen.boot.builderVerbosity below.
-[[ $# -ne 1 ]] && echo -e "\e[1;31merror:\e[0m xenBootBuilder must be called with exactly one verbosity argument. See the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option." && exit 1
-
-case "$1" in
-    "quiet") true ;;
-    "default" | "info") echo -n "Installing Xen Project Hypervisor boot entries..." ;;
-    "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m called with the '$1' flag" ;;
-    *)
-        echo -e "\e[1;31merror:\e[0m xenBootBuilder was called with an invalid argument. See the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option."
-        exit 2
-        ;;
-esac
-
-# Get the current Xen generations and store them in an array. This will be used
-# for displaying the diff later, if xenBootBuilder was called with `info`.
-# We also delete the current Xen entries here, as they'll be rebuilt later if
-# the corresponding NixOS generation still exists.
-mapfile -t preGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
-if [ "$1" = "debug" ]; then
-    if ((${#preGenerations[@]} == 0)); then
-        echo -e "\e[1;34mxenBootBuilder:\e[0m no previous Xen entries."
-    else
-        echo -e "\e[1;34mxenBootBuilder:\e[0m deleting the following stale xen entries:" && for debugGen in "${preGenerations[@]}"; do echo "                - $debugGen"; done
-    fi
-fi
-
-# Cleanup all Xen entries.
-rm -f "$efiMountPoint"/{loader/entries/xen-*.conf,efi/nixos/xen-*.efi}
-
-# Main array for storing which generations exist in $efiMountPoint after
-# systemd-boot-builder.py builds the main entries.
-mapfile -t gens < <(find "$efiMountPoint"/loader/entries -type f -name 'nixos-*.conf' | sort -V)
-[ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m found the following NixOS boot entries:" && for debugGen in "${gens[@]}"; do echo "                - $debugGen"; done
-
-# This is the main loop that installs the Xen entries.
-for gen in "${gens[@]}"; do
-
-    # We discover the path to Bootspec through the init attribute in the entries,
-    # as it is equivalent to $toplevel/init.
-    bootspecFile="$(sed -nr 's/^options init=(.*)\/init.*$/\1/p' "$gen")/boot.json"
-    [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m processing bootspec file $bootspecFile"
-
-    # We do nothing if the Bootspec for the current $gen does not contain the Xen
-    # extension, which is added as a configuration attribute below.
-    # We determine this by checking for the v1 or v2 bootspec extension,
-    # and setting the appropriate attributes based on version
-    xenSpecVer=""
-    xenParamVar=""
-    xenEfiPath=""
-    if grep -sq '"org.xenproject.bootspec.v1"' "$bootspecFile"; then
-        xenSpecVer="v1"
-        xenParamVar="xenParams"
-        xenEfiPath="xen"
-    fi
-    # We prefer the v2 extension, so if both are present somehow,
-    # we will use the v2 attributes
-    if grep -sq '"org.xenproject.bootspec.v2"' "$bootspecFile"; then
-        xenSpecVer="v2"
-        xenParamVar="params"
-        xenEfiPath="efiPath"
-    fi
-    # Check for a valid Xen spec being detected
-    if [ -n "$xenSpecVer" ]; then
-        [ "$1" = "debug" ] && echo -e "                \e[1;32msuccess:\e[0m found $xenSpecVer Xen entries in $gen."
-
-        # TODO: Support DeviceTree booting. Xen has some special handling for DeviceTree
-        # attributes, which will need to be translated in a boot script similar to this
-        # one. Having a DeviceTree entry is rare, and it is not always required for a
-        # successful boot, so we don't fail here, only warn with `debug`.
-        if grep -sq '"devicetree"' "$bootspecFile"; then
-            echo -e "\n\e[1;33mwarning:\e[0m $gen has a \e[1;34morg.nixos.systemd-boot.devicetree\e[0m Bootspec entry. Xen currently does not support DeviceTree, so this value will be ignored in the Xen boot entries, which may cause them to \e[1;31mfail to boot\e[0m."
-        else
-            [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m no DeviceTree entries found in $gen."
-        fi
-
-        # Prepare required attributes for `xen.cfg/xen.conf`. It inherits the name of
-        # the corresponding nixos generation, substituting `nixos` with `xen`:
-        # `xen-$profile-generation-$number-specialisation-$specialisation.{cfg,conf}`
-        xenGen=$(echo "$gen" | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
-        bootParams=$(jq -re ".\"org.xenproject.bootspec.$xenSpecVer\".$xenParamVar | join(\" \")" "$bootspecFile")
-        kernel=$(jq -re '."org.nixos.bootspec.v1".kernel | sub("^/nix/store/"; "") | sub("/bzImage"; "-bzImage.efi")' "$bootspecFile")
-        kernelParams=$(jq -re '."org.nixos.bootspec.v1".kernelParams | join(" ")' "$bootspecFile")
-        initrd=$(jq -re '."org.nixos.bootspec.v1".initrd | sub("^/nix/store/"; "") | sub("/initrd"; "-initrd.efi")' "$bootspecFile")
-        init=$(jq -re '."org.nixos.bootspec.v1".init' "$bootspecFile")
-        title=$(sed -nr 's/^title (.*)$/\1/p' "$gen")
-        version=$(sed -nr 's/^version (.*)$/\1/p' "$gen")
-        machineID=$(sed -nr 's/^machine-id (.*)$/\1/p' "$gen")
-        sortKey=$(sed -nr 's/^sort-key (.*)$/\1/p' "$gen")
-
-        # Write `xen.cfg` to a temporary location prior to UKI creation.
-        tmpCfg=$(mktemp)
-        [ "$1" = "debug" ] && echo -ne "\e[1;34mxenBootBuilder:\e[0m writing $xenGen.cfg to temporary file..."
-        cat > "$tmpCfg" << EOF
-[global]
-default=xen
-
-[xen]
-options=$bootParams
-kernel=$kernel init=$init $kernelParams
-ramdisk=$initrd
-EOF
-        [ "$1" = "debug" ] && echo -e "done."
-
-        # Create Xen UKI for $generation. Most of this is lifted from
-        # https://xenbits.xenproject.org/docs/unstable/misc/efi.html.
-        [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m making Xen UKI..."
-        xenEfi=$(jq -re ".\"org.xenproject.bootspec.$xenSpecVer\".$xenEfiPath" "$bootspecFile")
-        finalSection=$(objdump --header --wide "$xenEfi" | tail -n +6 | sort --key="4,4" | tail -n 1 | grep -Eo '\.[a-z]*')
-        padding=$(objdump --header --section="$finalSection" "$xenEfi" | awk -v section="$finalSection" '$0 ~ section { printf("0x%016x\n", and(strtonum("0x"$3) + strtonum("0x"$4) + 0xfff, compl(0xfff)))};')
-        [ "$1" = "debug" ] && echo "               - padding: $padding"
-        objcopy \
-            --add-section .config="$tmpCfg" \
-            --change-section-vma .config="$padding" \
-            "$xenEfi" \
-            "$efiMountPoint"/EFI/nixos/"$xenGen".efi
-        [ "$1" = "debug" ] && echo -e "               - \e[1;32msuccessfully built\e[0m $xenGen.efi"
-        rm -f "$tmpCfg"
-
-        # Write `xen.conf`.
-        [ "$1" = "debug" ] && echo -ne "\e[1;34mxenBootBuilder:\e[0m writing $xenGen.conf to EFI System Partition..."
-        cat > "$efiMountPoint"/loader/entries/"$xenGen".conf << EOF
-title $title (with Xen Hypervisor)
-version $version
-efi /EFI/nixos/$xenGen.efi
-machine-id $machineID
-sort-key $sortKey
-EOF
-        [ "$1" = "debug" ] && echo -e "done."
-
-    # Sometimes, garbage collection weirdness causes a generation to still exist in
-    # the loader entries, but its Bootspec file was deleted. We consider such a
-    # generation to be invalid, but we don't write extra code to handle this
-    # situation, as supressing grep's error messages above is quite enough, and the
-    # error message below is still technically correct, as no Xen can be found in
-    # something that does not exist.
-    else
-        [ "$1" = "debug" ] && echo -e "                \e[1;33mwarning:\e[0m \e[1;31mno Xen found\e[0m in $gen."
-    fi
-done
-
-# Counterpart to the preGenerations array above. We use it to diff the
-# generations created/deleted when callled with the `info` argument.
-mapfile -t postGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
-
-# In the event the script does nothing, guide the user to debug, as it'll only
-# ever run when Xen is enabled, and it makes no sense to enable Xen and not have
-# any hypervisor boot entries.
-if ((${#postGenerations[@]} == 0)); then
-    case "$1" in
-        "default" | "info") echo "none found." && echo -e "If you believe this is an error, set the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option to \e[1;34m\"debug\"\e[0m and rebuild to print debug logs." ;;
-        "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m wrote \e[1;31mno generations\e[0m. Most likely, there were no generations with a valid \e[1;34morg.xenproject.bootspec.v1\e[0m or \e[1;34morg.xenproject.bootspec.v2\e[0m entry." ;;
-    esac
-
-# If the script is successful, change the default boot, say "done.", write a
-# diff, or print the total files written, depending on the argument this script
-# was called with. We use some dumb dependencies here, like `diff` or `bat` for
-# colourisation, but they're only included  with the `info` argument.
-#
-# It's also fine to change the default here, as this runs after the
-# `systemd-boot-builder.py` script, which overwrites the file, and this script
-# does not run after an user disables the Xen module.
-else
-    sed --in-place 's/^default nixos-/default xen-/g' "$efiMountPoint"/loader/loader.conf
-    case "$1" in
-        "default" | "info") echo "done." ;;
-        "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m \e[1;32msuccessfully wrote\e[0m the following generations:" && for debugGen in "${postGenerations[@]}"; do echo "                - $debugGen"; done ;;
-    esac
-    if [ "$1" = "info" ]; then
-        if [[ ${#preGenerations[@]} == "${#postGenerations[@]}" ]]; then
-            echo -e "\e[1;33mNo Change:\e[0m Xen Project Hypervisor boot entries were refreshed, but their contents are identical."
-        else
-            echo -e "\e[1;32mSuccess:\e[0m Changed the following boot entries:"
-            # We briefly unset errexit and pipefail here, as GNU diff has no option to not fail when files differ.
-            set +o errexit
-            set +o pipefail
-            diff <(echo "${preGenerations[*]}" | tr ' ' '\n') <(echo "${postGenerations[*]}" | tr ' ' '\n') -U 0 | grep --invert-match --extended-regexp '^(@@|---|\+\+\+).*' | sed '1{/^-$/d}' | bat --language diff --theme ansi --paging=never --plain
-            true
-            set -o errexit
-            set -o pipefail
-        fi
-    fi
-fi
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
deleted file mode 100644
index 014fb864da80..000000000000
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ /dev/null
@@ -1,943 +0,0 @@
-# Xen Project Hypervisor (Dom0) support.
-
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (builtins) readFile;
-  inherit (lib.meta) hiPrio;
-  inherit (lib.modules) mkRemovedOptionModule mkRenamedOptionModule mkIf;
-  inherit (lib.options)
-    mkOption
-    mkEnableOption
-    literalExpression
-    mkPackageOption
-    ;
-  inherit (lib.types)
-    listOf
-    str
-    ints
-    lines
-    enum
-    path
-    submodule
-    addCheck
-    float
-    bool
-    int
-    nullOr
-    ;
-  inherit (lib.lists) optional optionals;
-  inherit (lib.strings) hasSuffix optionalString;
-  inherit (lib.meta) getExe;
-  inherit (lib.attrsets) optionalAttrs;
-  inherit (lib.trivial) boolToString;
-  inherit (lib.teams.xen) members;
-
-  cfg = config.virtualisation.xen;
-
-  xenBootBuilder = pkgs.writeShellApplication {
-    name = "xenBootBuilder";
-    runtimeInputs =
-      (with pkgs; [
-        binutils
-        coreutils
-        findutils
-        gawk
-        gnugrep
-        gnused
-        jq
-      ])
-      ++ optionals (cfg.boot.builderVerbosity == "info") (
-        with pkgs;
-        [
-          bat
-          diffutils
-        ]
-      );
-    runtimeEnv = {
-      efiMountPoint = config.boot.loader.efi.efiSysMountPoint;
-    };
-
-    # We disable SC2016 because we don't want to expand the regexes in the sed commands.
-    excludeShellChecks = [ "SC2016" ];
-
-    text = readFile ./xen-boot-builder.sh;
-  };
-in
-
-{
-  imports = [
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "name"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "address"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "prefixLength"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "forwardDns"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "qemu-package"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "qemu"
-        "package"
-      ]
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "package-qemu"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "qemu"
-        "package"
-      ]
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "stored"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "store"
-        "path"
-      ]
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "efi"
-        "bootBuilderVerbosity"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "boot"
-        "builderVerbosity"
-      ]
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bootParams"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "boot"
-        "params"
-      ]
-    )
-    (mkRenamedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "efi"
-        "path"
-      ]
-      [
-        "virtualisation"
-        "xen"
-        "boot"
-        "efi"
-        "path"
-      ]
-    )
-  ];
-
-  ## Interface ##
-
-  options.virtualisation.xen = {
-
-    enable = mkEnableOption "the Xen Project Hypervisor, a virtualisation technology defined as a *type-1 hypervisor*, which allows multiple virtual machines, known as *domains*, to run concurrently on the physical machine. NixOS runs as the privileged *Domain 0*. This option requires a reboot into a Xen kernel to take effect";
-
-    debug = mkEnableOption "Xen debug features for Domain 0. This option enables some hidden debugging tests and features, and should not be used in production";
-
-    trace = mkOption {
-      type = bool;
-      default = cfg.debug;
-      defaultText = literalExpression "false";
-      example = true;
-      description = "Whether to enable Xen debug tracing and logging for Domain 0.";
-    };
-
-    package = mkPackageOption pkgs "Xen Hypervisor" { default = [ "xen" ]; };
-
-    qemu = {
-      package = mkPackageOption pkgs "QEMU (with Xen Hypervisor support)" {
-        default = [ "qemu_xen" ];
-      };
-      pidFile = mkOption {
-        type = path;
-        default = "/run/xen/qemu-dom0.pid";
-        example = "/var/run/xen/qemu-dom0.pid";
-        description = "Path to the QEMU PID file.";
-      };
-    };
-
-    boot = {
-      params = mkOption {
-        default = [ ];
-        example = ''
-          [
-            "iommu=force:true,qinval:true,debug:true"
-            "noreboot=true"
-            "vga=ask"
-          ]
-        '';
-        type = listOf str;
-        description = ''
-          Xen Command Line parameters passed to Domain 0 at boot time.
-          Note: these are different from `boot.kernelParams`. See
-          the [Xen documentation](https://xenbits.xenproject.org/docs/unstable/misc/xen-command-line.html) for more information.
-        '';
-      };
-      builderVerbosity = mkOption {
-        type = enum [
-          "default"
-          "info"
-          "debug"
-          "quiet"
-        ];
-        default = "default";
-        example = "info";
-        description = ''
-          The boot entry builder script should be called with exactly one of the following arguments in order to specify its verbosity:
-
-          - `quiet` supresses all messages.
-
-          - `default` adds a simple "Installing Xen Project Hypervisor boot entries...done." message to the script.
-
-          - `info` is the same as `default`, but it also prints a diff with information on which generations were altered.
-            - This option adds two extra dependencies to the script: `diffutils` and `bat`.
-
-          - `debug` prints information messages for every single step of the script.
-
-          This option does not alter the actual functionality of the script, just the number of messages printed when rebuilding the system.
-        '';
-      };
-      bios = {
-        path = mkOption {
-          type = path;
-          default = "${cfg.package.boot}/${cfg.package.multiboot}";
-          defaultText = literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.multiboot}";
-          example = literalExpression "\${config.virtualisation.xen.package}/boot/xen-\${config.virtualisation.xen.package.version}";
-          description = ''
-            Path to the Xen `multiboot` binary used for BIOS booting.
-            Unless you're building your own Xen derivation, you should leave this
-            option as the default value.
-          '';
-        };
-      };
-      efi = {
-        path = mkOption {
-          type = path;
-          default = "${cfg.package.boot}/${cfg.package.efi}";
-          defaultText = literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.efi}";
-          example = literalExpression "\${config.virtualisation.xen.package}/boot/efi/efi/nixos/xen-\${config.virtualisation.xen.package.version}.efi";
-          description = ''
-            Path to xen.efi. `pkgs.xen` is patched to install the xen.efi file
-            on `$boot/boot/xen.efi`, but an unpatched Xen build may install it
-            somewhere else, such as `$out/boot/efi/efi/nixos/xen.efi`. Unless
-            you're building your own Xen derivation, you should leave this
-            option as the default value.
-          '';
-        };
-      };
-    };
-
-    dom0Resources = {
-      maxVCPUs = mkOption {
-        default = 0;
-        example = 4;
-        type = ints.unsigned;
-        description = ''
-          Amount of virtual CPU cores allocated to Domain 0 on boot.
-          If set to 0, all cores are assigned to Domain 0, and
-          unprivileged domains will compete with Domain 0 for CPU time.
-        '';
-      };
-
-      memory = mkOption {
-        default = 0;
-        example = 512;
-        type = ints.unsigned;
-        description = ''
-          Amount of memory (in MiB) allocated to Domain 0 on boot.
-          If set to 0, all memory is assigned to Domain 0, and
-          unprivileged domains will compete with Domain 0 for free RAM.
-        '';
-      };
-
-      maxMemory = mkOption {
-        default = cfg.dom0Resources.memory;
-        defaultText = literalExpression "config.virtualisation.xen.dom0Resources.memory";
-        example = 1024;
-        type = ints.unsigned;
-        description = ''
-          Maximum amount of memory (in MiB) that Domain 0 can
-          dynamically allocate to itself. Does nothing if set
-          to the same amount as virtualisation.xen.memory, or
-          if that option is set to 0.
-        '';
-      };
-    };
-
-    domains = {
-      extraConfig = mkOption {
-        type = lines;
-        default = "";
-        example = ''
-          XENDOMAINS_SAVE=/persist/xen/save
-          XENDOMAINS_RESTORE=false
-          XENDOMAINS_CREATE_USLEEP=10000000
-        '';
-        description = ''
-          Options defined here will override the defaults for xendomains.
-          The default options can be seen in the file included from
-          /etc/default/xendomains.
-        '';
-      };
-    };
-
-    store = {
-      path = mkOption {
-        type = path;
-        default = "${cfg.package}/bin/oxenstored";
-        defaultText = literalExpression "\${config.virtualisation.xen.package}/bin/oxenstored";
-        example = literalExpression "\${config.virtualisation.xen.package}/bin/xenstored";
-        description = ''
-          Path to the Xen Store Daemon. This option is useful to
-          switch between the legacy C-based Xen Store Daemon, and
-          the newer OCaml-based Xen Store Daemon, `oxenstored`.
-        '';
-      };
-      type = mkOption {
-        type = enum [
-          "c"
-          "ocaml"
-        ];
-        default = if (hasSuffix "oxenstored" cfg.store.path) then "ocaml" else "c";
-        internal = true;
-        readOnly = true;
-        description = "Helper internal option that determines the type of the Xen Store Daemon based on cfg.store.path.";
-      };
-      settings = mkOption {
-        default = { };
-        example = {
-          enableMerge = false;
-          quota.maxWatchEvents = 2048;
-          quota.enable = true;
-          conflict.maxHistorySeconds = 0.12;
-          conflict.burstLimit = 15.0;
-          xenstored.log.file = "/dev/null";
-          xenstored.log.level = "info";
-        };
-        description = ''
-          The OCaml-based Xen Store Daemon configuration. This
-          option does nothing with the C-based `xenstored`.
-        '';
-        type = submodule {
-          options = {
-            pidFile = mkOption {
-              default = "/run/xen/xenstored.pid";
-              example = "/var/run/xen/xenstored.pid";
-              type = path;
-              description = "Path to the Xen Store Daemon PID file.";
-            };
-            testEAGAIN = mkOption {
-              default = cfg.debug;
-              defaultText = literalExpression "config.virtualisation.xen.debug";
-              example = true;
-              type = bool;
-              visible = false;
-              description = "Randomly fail a transaction with EAGAIN. This option is used for debugging purposes only.";
-            };
-            enableMerge = mkOption {
-              default = true;
-              example = false;
-              type = bool;
-              description = "Whether to enable transaction merge support.";
-            };
-            conflict = {
-              burstLimit = mkOption {
-                default = 5.0;
-                example = 15.0;
-                type = addCheck (
-                  float
-                  // {
-                    name = "nonnegativeFloat";
-                    description = "nonnegative floating point number, meaning >=0";
-                    descriptionClass = "nonRestrictiveClause";
-                  }
-                ) (n: n >= 0);
-                description = ''
-                  Limits applied to domains whose writes cause other domains' transaction
-                  commits to fail. Must include decimal point.
-
-                  The burst limit is the number of conflicts a domain can cause to
-                  fail in a short period; this value is used for both the initial and
-                  the maximum value of each domain's conflict-credit, which falls by
-                  one point for each conflict caused, and when it reaches zero the
-                  domain's requests are ignored.
-                '';
-              };
-              maxHistorySeconds = mkOption {
-                default = 5.0e-2;
-                example = 1.0;
-                type = addCheck (float // { description = "nonnegative floating point number, meaning >=0"; }) (
-                  n: n >= 0
-                );
-                description = ''
-                  Limits applied to domains whose writes cause other domains' transaction
-                  commits to fail. Must include decimal point.
-
-                  The conflict-credit is replenished over time:
-                  one point is issued after each conflict.maxHistorySeconds, so this
-                  is the minimum pause-time during which a domain will be ignored.
-                '';
-              };
-              rateLimitIsAggregate = mkOption {
-                default = true;
-                example = false;
-                type = bool;
-                description = ''
-                  If the conflict.rateLimitIsAggregate option is `true`, then after each
-                  tick one point of conflict-credit is given to just one domain: the
-                  one at the front of the queue. If `false`, then after each tick each
-                  domain gets a point of conflict-credit.
-
-                  In environments where it is known that every transaction will
-                  involve a set of nodes that is writable by at most one other domain,
-                  then it is safe to set this aggregate limit flag to `false` for better
-                  performance. (This can be determined by considering the layout of
-                  the xenstore tree and permissions, together with the content of the
-                  transactions that require protection.)
-
-                  A transaction which involves a set of nodes which can be modified by
-                  multiple other domains can suffer conflicts caused by any of those
-                  domains, so the flag must be set to `true`.
-                '';
-              };
-            };
-            perms = {
-              enable = mkOption {
-                default = true;
-                example = false;
-                type = bool;
-                description = "Whether to enable the node permission system.";
-              };
-              enableWatch = mkOption {
-                default = true;
-                example = false;
-                type = bool;
-                description = ''
-                  Whether to enable the watch permission system.
-
-                  When this is set to `true`, unprivileged guests can only get watch events
-                  for xenstore entries that they would've been able to read.
-
-                  When this is set to `false`, unprivileged guests may get watch events
-                  for xenstore entries that they cannot read. The watch event contains
-                  only the entry name, not the value.
-                  This restores behaviour prior to [XSA-115](https://xenbits.xenproject.org/xsa/advisory-115.html).
-                '';
-              };
-            };
-            quota = {
-              enable = mkOption {
-                default = true;
-                example = false;
-                type = bool;
-                description = "Whether to enable the quota system.";
-              };
-              maxEntity = mkOption {
-                default = 1000;
-                example = 1024;
-                type = ints.positive;
-                description = "Entity limit for transactions.";
-              };
-              maxSize = mkOption {
-                default = 2048;
-                example = 4096;
-                type = ints.positive;
-                description = "Size limit for transactions.";
-              };
-              maxWatch = mkOption {
-                default = 100;
-                example = 256;
-                type = ints.positive;
-                description = "Maximum number of watches by the Xenstore Watchdog.";
-              };
-              transaction = mkOption {
-                default = 10;
-                example = 50;
-                type = ints.positive;
-                description = "Maximum number of transactions.";
-              };
-              maxRequests = mkOption {
-                default = 1024;
-                example = 1024;
-                type = ints.positive;
-                description = "Maximum number of requests per transaction.";
-              };
-              maxPath = mkOption {
-                default = 1024;
-                example = 1024;
-                type = ints.positive;
-                description = "Path limit for the quota system.";
-              };
-              maxOutstanding = mkOption {
-                default = 1024;
-                example = 1024;
-                type = ints.positive;
-                description = "Maximum outstanding requests, i.e. in-flight requests / domain.";
-              };
-              maxWatchEvents = mkOption {
-                default = 1024;
-                example = 2048;
-                type = ints.positive;
-                description = "Maximum number of outstanding watch events per watch.";
-              };
-            };
-            persistent = mkOption {
-              default = false;
-              example = true;
-              type = bool;
-              description = "Whether to activate the filed base backend.";
-            };
-            xenstored = {
-              log = {
-                file = mkOption {
-                  default = "/var/log/xen/xenstored.log";
-                  example = "/dev/null";
-                  type = path;
-                  description = "Path to the Xen Store log file.";
-                };
-                level = mkOption {
-                  default = if cfg.trace then "debug" else null;
-                  defaultText = literalExpression "if (config.virtualisation.xen.trace == true) then \"debug\" else null";
-                  example = "error";
-                  type = nullOr (enum [
-                    "debug"
-                    "info"
-                    "warn"
-                    "error"
-                  ]);
-                  description = "Logging level for the Xen Store.";
-                };
-                # The hidden options below have no upstream documentation whatsoever.
-                # The nb* options appear to alter the log rotation behaviour, and
-                # the specialOps option appears to affect the Xenbus logging logic.
-                nbFiles = mkOption {
-                  default = 10;
-                  example = 16;
-                  type = int;
-                  visible = false;
-                  description = "Set `xenstored-log-nb-files`.";
-                };
-              };
-              accessLog = {
-                file = mkOption {
-                  default = "/var/log/xen/xenstored-access.log";
-                  example = "/var/log/security/xenstored-access.log";
-                  type = path;
-                  description = "Path to the Xen Store access log file.";
-                };
-                nbLines = mkOption {
-                  default = 13215;
-                  example = 16384;
-                  type = int;
-                  visible = false;
-                  description = "Set `access-log-nb-lines`.";
-                };
-                nbChars = mkOption {
-                  default = 180;
-                  example = 256;
-                  type = int;
-                  visible = false;
-                  description = "Set `acesss-log-nb-chars`.";
-                };
-                specialOps = mkOption {
-                  default = false;
-                  example = true;
-                  type = bool;
-                  visible = false;
-                  description = "Set `access-log-special-ops`.";
-                };
-              };
-              xenfs = {
-                kva = mkOption {
-                  default = "/proc/xen/xsd_kva";
-                  example = cfg.store.settings.xenstored.xenfs.kva;
-                  type = path;
-                  visible = false;
-                  description = ''
-                    Path to the Xen Store Daemon KVA location inside the XenFS pseudo-filesystem.
-                    While it is possible to alter this value, some drivers may be hardcoded to follow the default paths.
-                  '';
-                };
-                port = mkOption {
-                  default = "/proc/xen/xsd_port";
-                  example = cfg.store.settings.xenstored.xenfs.port;
-                  type = path;
-                  visible = false;
-                  description = ''
-                    Path to the Xen Store Daemon userspace port inside the XenFS pseudo-filesystem.
-                    While it is possible to alter this value, some drivers may be hardcoded to follow the default paths.
-                  '';
-                };
-              };
-            };
-            ringScanInterval = mkOption {
-              default = 20;
-              example = 30;
-              type = addCheck (
-                int
-                // {
-                  name = "nonzeroInt";
-                  description = "nonzero signed integer, meaning !=0";
-                  descriptionClass = "nonRestrictiveClause";
-                }
-              ) (n: n != 0);
-              description = ''
-                Perodic scanning for all the rings as a safenet for lazy clients.
-                Define the interval in seconds; set to a negative integer to disable.
-              '';
-            };
-          };
-        };
-      };
-    };
-  };
-
-  ## Implementation ##
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = pkgs.stdenv.hostPlatform.isx86_64;
-        message = "Xen is currently not supported on ${pkgs.stdenv.hostPlatform.system}.";
-      }
-      {
-        assertion =
-          config.boot.loader.systemd-boot.enable
-          || (config.boot ? lanzaboote) && config.boot.lanzaboote.enable
-          || config.boot.loader.limine.enable;
-        message = "Xen only supports booting on systemd-boot, Lanzaboote or Limine.";
-      }
-      {
-        assertion = config.boot.initrd.systemd.enable;
-        message = "Xen does not support the legacy script-based Stage 1 initrd.";
-      }
-      {
-        assertion = cfg.dom0Resources.maxMemory >= cfg.dom0Resources.memory;
-        message = ''
-          You have allocated more memory to dom0 than virtualisation.xen.dom0Resources.maxMemory
-          allows for. Please increase the maximum memory limit, or decrease the default memory allocation.
-        '';
-      }
-      {
-        assertion = cfg.debug -> cfg.trace;
-        message = "Xen's debugging features are enabled, but logging is disabled. This is most likely not what you want.";
-      }
-      {
-        assertion = cfg.store.settings.quota.maxWatchEvents >= cfg.store.settings.quota.maxOutstanding;
-        message = ''
-          Upstream Xen recommends that maxWatchEvents be equal to or greater than maxOutstanding,
-          in order to mitigate denial of service attacks from malicious frontends.
-        '';
-      }
-    ];
-
-    virtualisation.xen.boot.params =
-      optionals cfg.trace [
-        "loglvl=all"
-        "guest_loglvl=all"
-      ]
-      ++
-        optional (cfg.dom0Resources.memory != 0)
-          "dom0_mem=${toString cfg.dom0Resources.memory}M${
-            optionalString (
-              cfg.dom0Resources.memory != cfg.dom0Resources.maxMemory
-            ) ",max:${toString cfg.dom0Resources.maxMemory}M"
-          }"
-      ++ optional (
-        cfg.dom0Resources.maxVCPUs != 0
-      ) "dom0_max_vcpus=${toString cfg.dom0Resources.maxVCPUs}";
-
-    boot = {
-      kernelModules = [
-        "xen-evtchn"
-        "xen-gntdev"
-        "xen-gntalloc"
-        "xen-blkback"
-        "xen-netback"
-        "xen-pciback"
-        "evtchn"
-        "gntdev"
-        "netbk"
-        "blkbk"
-        "xen-scsibk"
-        "usbbk"
-        "pciback"
-        "xen-acpi-processor"
-        "blktap2"
-        "tun"
-        "netxen_nic"
-        "xen_wdt"
-        "xen-acpi-processor"
-        "xen-privcmd"
-        "xen-scsiback"
-        "xenfs"
-      ];
-
-      # The xenfs module is needed to mount /proc/xen.
-      initrd.kernelModules = [ "xenfs" ];
-
-      # Increase the number of loopback devices from the default (8),
-      # which is way too small because every VM virtual disk requires a
-      # loopback device.
-      extraModprobeConfig = ''
-        options loop max_loop=64
-      '';
-
-      # Xen Bootspec extension. This extension allows NixOS bootloaders to
-      # fetch the dom0 kernel paths and access the `cfg.boot.params` option.
-      bootspec.extensions = {
-        # Bootspec extension v1 is deprecated, and will be removed in 26.05
-        # It is present for backwards compatibility
-        "org.xenproject.bootspec.v1" = {
-          xen = cfg.boot.efi.path;
-          xenParams = cfg.boot.params;
-        };
-        # Bootspec extension v2 includes more detail,
-        # including supporting multiboot, and is the current supported
-        # bootspec extension
-        "org.xenproject.bootspec.v2" = {
-          efiPath = cfg.boot.efi.path;
-          multibootPath = cfg.boot.bios.path;
-          version = cfg.package.version;
-          params = cfg.boot.params;
-        };
-      };
-
-      # See the `xenBootBuilder` script in the main `let...in` statement of this file.
-      loader.systemd-boot.extraInstallCommands = ''
-        ${getExe xenBootBuilder} ${cfg.boot.builderVerbosity}
-      '';
-    };
-
-    # Domain 0 requires a pvops-enabled kernel.
-    # All NixOS kernels come with this enabled by default; this is merely a sanity check.
-    system.requiredKernelConfig = with config.lib.kernelConfig; [
-      (isYes "XEN")
-      (isYes "X86_IO_APIC")
-      (isYes "ACPI")
-      (isYes "XEN_DOM0")
-      (isYes "PCI_XEN")
-      (isYes "XEN_DEV_EVTCHN")
-      (isYes "XENFS")
-      (isYes "XEN_COMPAT_XENFS")
-      (isYes "XEN_SYS_HYPERVISOR")
-      (isYes "XEN_GNTDEV")
-      (isYes "XEN_BACKEND")
-      (isModule "XEN_NETDEV_BACKEND")
-      (isModule "XEN_BLKDEV_BACKEND")
-      (isModule "XEN_PCIDEV_BACKEND")
-      (isYes "XEN_BALLOON")
-      (isYes "XEN_SCRUB_PAGES")
-    ];
-
-    environment = {
-      systemPackages = [
-        cfg.package
-        (hiPrio cfg.qemu.package)
-      ];
-      etc =
-        # Set up Xen Domain 0 configuration files.
-        {
-          "xen/xl.conf".source = "${cfg.package}/etc/xen/xl.conf"; # TODO: Add options to configure xl.conf declaratively. It's worth considering making a new "xl value" type, as it could be reused to produce xl.cfg (domain definition) files.
-          "xen/scripts-xen" = {
-            source = "${cfg.package}/etc/xen/scripts/*";
-            target = "xen/scripts";
-          };
-          "default/xencommons".text = ''
-            source ${cfg.package}/etc/default/xencommons
-
-            XENSTORED="${cfg.store.path}"
-            QEMU_XEN="${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386}"
-            ${optionalString cfg.trace ''
-              XENSTORED_TRACE=yes
-              XENCONSOLED_TRACE=all
-            ''}
-          '';
-          "default/xendomains".text = ''
-            source ${cfg.package}/etc/default/xendomains
-
-            ${cfg.domains.extraConfig}
-          '';
-        }
-        # The OCaml-based Xen Store Daemon requires /etc/xen/oxenstored.conf to start.
-        // optionalAttrs (cfg.store.type == "ocaml") {
-          "xen/oxenstored.conf".text = ''
-            pid-file = ${cfg.store.settings.pidFile}
-            test-eagain = ${boolToString cfg.store.settings.testEAGAIN}
-            merge-activate = ${toString cfg.store.settings.enableMerge}
-            conflict-burst-limit = ${toString cfg.store.settings.conflict.burstLimit}
-            conflict-max-history-seconds = ${toString cfg.store.settings.conflict.maxHistorySeconds}
-            conflict-rate-limit-is-aggregate = ${toString cfg.store.settings.conflict.rateLimitIsAggregate}
-            perms-activate = ${toString cfg.store.settings.perms.enable}
-            perms-watch-activate = ${toString cfg.store.settings.perms.enableWatch}
-            quota-activate = ${toString cfg.store.settings.quota.enable}
-            quota-maxentity = ${toString cfg.store.settings.quota.maxEntity}
-            quota-maxsize = ${toString cfg.store.settings.quota.maxSize}
-            quota-maxwatch = ${toString cfg.store.settings.quota.maxWatch}
-            quota-transaction = ${toString cfg.store.settings.quota.transaction}
-            quota-maxrequests = ${toString cfg.store.settings.quota.maxRequests}
-            quota-path-max = ${toString cfg.store.settings.quota.maxPath}
-            quota-maxoutstanding = ${toString cfg.store.settings.quota.maxOutstanding}
-            quota-maxwatchevents = ${toString cfg.store.settings.quota.maxWatchEvents}
-            persistent = ${boolToString cfg.store.settings.persistent}
-            xenstored-log-file = ${cfg.store.settings.xenstored.log.file}
-            xenstored-log-level = ${
-              if isNull cfg.store.settings.xenstored.log.level then
-                "null"
-              else
-                cfg.store.settings.xenstored.log.level
-            }
-            xenstored-log-nb-files = ${toString cfg.store.settings.xenstored.log.nbFiles}
-            access-log-file = ${cfg.store.settings.xenstored.accessLog.file}
-            access-log-nb-lines = ${toString cfg.store.settings.xenstored.accessLog.nbLines}
-            acesss-log-nb-chars = ${toString cfg.store.settings.xenstored.accessLog.nbChars}
-            access-log-special-ops = ${boolToString cfg.store.settings.xenstored.accessLog.specialOps}
-            ring-scan-interval = ${toString cfg.store.settings.ringScanInterval}
-            xenstored-kva = ${cfg.store.settings.xenstored.xenfs.kva}
-            xenstored-port = ${cfg.store.settings.xenstored.xenfs.port}
-          '';
-        };
-    };
-
-    # Xen provides udev rules.
-    services.udev.packages = [ cfg.package ];
-
-    systemd = {
-      # Xen provides systemd units.
-      packages = [ cfg.package ];
-
-      mounts = [
-        {
-          description = "Mount /proc/xen files";
-          what = "xenfs";
-          where = "/proc/xen";
-          type = "xenfs";
-          unitConfig = {
-            ConditionPathExists = "/proc/xen";
-            RefuseManualStop = "true";
-          };
-        }
-      ];
-
-      services = {
-
-        # While this service is installed by the `xen` package, it shouldn't be used in dom0.
-        xendriverdomain.enable = false;
-
-        xenstored = {
-          wantedBy = [ "multi-user.target" ];
-          preStart = ''
-            export XENSTORED_ROOTDIR="/var/lib/xenstored"
-            rm -f "$XENSTORED_ROOTDIR"/tdb* &>/dev/null
-            mkdir -p /var/{run,log,lib}/xen
-          '';
-        };
-
-        xen-init-dom0 = {
-          restartIfChanged = false;
-          wantedBy = [ "multi-user.target" ];
-        };
-
-        xen-qemu-dom0-disk-backend = {
-          wantedBy = [ "multi-user.target" ];
-          serviceConfig = {
-            PIDFile = cfg.qemu.pidFile;
-            ExecStart = ''
-              ${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386} \
-              -xen-domid 0 -xen-attach -name dom0 -nographic -M xenpv \
-              -daemonize -monitor /dev/null -serial /dev/null -parallel \
-              /dev/null -nodefaults -no-user-config -pidfile \
-              ${cfg.qemu.pidFile}
-            '';
-          };
-        };
-
-        xenconsoled.wantedBy = [ "multi-user.target" ];
-
-        xen-watchdog = {
-          wantedBy = [ "multi-user.target" ];
-          serviceConfig = {
-            RestartSec = "1";
-            Restart = "on-failure";
-          };
-        };
-
-        xendomains = {
-          restartIfChanged = false;
-          path = [
-            cfg.package
-            cfg.qemu.package
-          ];
-          preStart = "mkdir -p /var/lock/subsys -m 755";
-          wantedBy = [ "multi-user.target" ];
-        };
-      };
-    };
-  };
-  meta.maintainers = members;
-}
diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
deleted file mode 100644
index 9c0045e8f8cc..000000000000
--- a/nixos/modules/virtualisation/xen-domU.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# Common configuration for Xen DomU NixOS virtual machines.
-
-{ ... }:
-
-{
-  boot.loader.grub.device = "nodev";
-
-  boot.initrd.kernelModules = [
-    "xen-blkfront"
-    "xen-tpmfront"
-    "xen-kbdfront"
-    "xen-fbfront"
-    "xen-netfront"
-    "xen-pcifront"
-    "xen-scsifront"
-  ];
-
-  # Send syslog messages to the Xen console.
-  services.syslogd.tty = "hvc0";
-
-  # Don't run ntpd, since we should get the correct time from Dom0.
-  services.timesyncd.enable = false;
-}
diff --git a/nixos/modules/virtualisation/xen/boot-builder.sh b/nixos/modules/virtualisation/xen/boot-builder.sh
new file mode 100755
index 000000000000..311c8d68b39c
--- /dev/null
+++ b/nixos/modules/virtualisation/xen/boot-builder.sh
@@ -0,0 +1,186 @@
+# This script is called by ./dom0.nix to create the Xen boot entries.
+# shellcheck shell=bash
+
+export LC_ALL=C
+
+# Handle input argument and exit if the flag is invalid. See virtualisation.xen.boot.builderVerbosity below.
+[[ $# -ne 1 ]] && echo -e "\e[1;31merror:\e[0m xenBootBuilder must be called with exactly one verbosity argument. See the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option." && exit 1
+
+case "$1" in
+    "quiet") true ;;
+    "default" | "info") echo -n "Installing Xen Project Hypervisor boot entries..." ;;
+    "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m called with the '$1' flag" ;;
+    *)
+        echo -e "\e[1;31merror:\e[0m xenBootBuilder was called with an invalid argument. See the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option."
+        exit 2
+        ;;
+esac
+
+# Get the current Xen generations and store them in an array. This will be used
+# for displaying the diff later, if xenBootBuilder was called with `info`.
+# We also delete the current Xen entries here, as they'll be rebuilt later if
+# the corresponding NixOS generation still exists.
+mapfile -t preGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
+if [ "$1" = "debug" ]; then
+    if ((${#preGenerations[@]} == 0)); then
+        echo -e "\e[1;34mxenBootBuilder:\e[0m no previous Xen entries."
+    else
+        echo -e "\e[1;34mxenBootBuilder:\e[0m deleting the following stale xen entries:" && for debugGen in "${preGenerations[@]}"; do echo "                - $debugGen"; done
+    fi
+fi
+
+# Cleanup all Xen entries.
+rm -f "$efiMountPoint"/{loader/entries/xen-*.conf,efi/nixos/xen-*.efi}
+
+# Main array for storing which generations exist in $efiMountPoint after
+# systemd-boot-builder.py builds the main entries.
+mapfile -t gens < <(find "$efiMountPoint"/loader/entries -type f -name 'nixos-*.conf' | sort -V)
+[ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m found the following NixOS boot entries:" && for debugGen in "${gens[@]}"; do echo "                - $debugGen"; done
+
+# This is the main loop that installs the Xen entries.
+for gen in "${gens[@]}"; do
+
+    # We discover the path to Bootspec through the init attribute in the entries,
+    # as it is equivalent to $toplevel/init.
+    bootspecFile="$(sed -nr 's/^options init=(.*)\/init.*$/\1/p' "$gen")/boot.json"
+    [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m processing bootspec file $bootspecFile"
+
+    # We do nothing if the Bootspec for the current $gen does not contain the Xen
+    # extension, which is added as a configuration attribute below.
+    # We determine this by checking for the v1 or v2 bootspec extension,
+    # and setting the appropriate attributes based on version
+    xenSpecVer=""
+    xenParamVar=""
+    xenEfiPath=""
+    if grep -sq '"org.xenproject.bootspec.v1"' "$bootspecFile"; then
+        xenSpecVer="v1"
+        xenParamVar="xenParams"
+        xenEfiPath="xen"
+    fi
+    # We prefer the v2 extension, so if both are present somehow,
+    # we will use the v2 attributes
+    if grep -sq '"org.xenproject.bootspec.v2"' "$bootspecFile"; then
+        xenSpecVer="v2"
+        xenParamVar="params"
+        xenEfiPath="efiPath"
+    fi
+    # Check for a valid Xen spec being detected
+    if [ -n "$xenSpecVer" ]; then
+        [ "$1" = "debug" ] && echo -e "                \e[1;32msuccess:\e[0m found $xenSpecVer Xen entries in $gen."
+        # TODO: Support DeviceTree booting. Xen has some special handling for DeviceTree
+        # attributes, which will need to be translated in a boot script similar to this
+        # one. Having a DeviceTree entry is rare, and it is not always required for a
+        # successful boot, so we don't fail here, only warn with `debug`.
+        if grep -sq '"devicetree"' "$bootspecFile"; then
+            echo -e "\n\e[1;33mwarning:\e[0m $gen has a \e[1;34morg.nixos.systemd-boot.devicetree\e[0m Bootspec entry. Xen currently does not support DeviceTree, so this value will be ignored in the Xen boot entries, which may cause them to \e[1;31mfail to boot\e[0m."
+        else
+            [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m no DeviceTree entries found in $gen."
+        fi
+
+        # Prepare required attributes for `xen.cfg/xen.conf`. It inherits the name of
+        # the corresponding nixos generation, substituting `nixos` with `xen`:
+        # `xen-$profile-generation-$number-specialisation-$specialisation.{cfg,conf}`
+        xenGen=$(echo "$gen" | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
+        bootParams=$(jq -re ".\"org.xenproject.bootspec.$xenSpecVer\".$xenParamVar | join(\" \")" "$bootspecFile")
+        kernel=$(jq -re '."org.nixos.bootspec.v1".kernel | sub("^/nix/store/"; "") | sub("/bzImage"; "-bzImage.efi")' "$bootspecFile")
+        kernelParams=$(jq -re '."org.nixos.bootspec.v1".kernelParams | join(" ")' "$bootspecFile")
+        initrd=$(jq -re '."org.nixos.bootspec.v1".initrd | sub("^/nix/store/"; "") | sub("/initrd"; "-initrd.efi")' "$bootspecFile")
+        init=$(jq -re '."org.nixos.bootspec.v1".init' "$bootspecFile")
+        title=$(sed -nr 's/^title (.*)$/\1/p' "$gen")
+        version=$(sed -nr 's/^version (.*)$/\1/p' "$gen")
+        machineID=$(sed -nr 's/^machine-id (.*)$/\1/p' "$gen")
+        sortKey=$(sed -nr 's/^sort-key (.*)$/\1/p' "$gen")
+
+        # Write `xen.cfg` to a temporary location prior to UKI creation.
+        tmpCfg=$(mktemp)
+        [ "$1" = "debug" ] && echo -ne "\e[1;34mxenBootBuilder:\e[0m writing $xenGen.cfg to temporary file..."
+        cat > "$tmpCfg" << EOF
+[global]
+default=xen
+
+[xen]
+options=$bootParams
+kernel=$kernel init=$init $kernelParams
+ramdisk=$initrd
+EOF
+        [ "$1" = "debug" ] && echo -e "done."
+
+        # Create Xen UKI for $generation. Most of this is lifted from
+        # https://xenbits.xenproject.org/docs/unstable/misc/efi.html.
+        [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m making Xen UKI..."
+        xenEfi=$(jq -re ".\"org.xenproject.bootspec.$xenSpecVer\".$xenEfiPath" "$bootspecFile")
+        finalSection=$(objdump --header --wide "$xenEfi" | tail -n +6 | sort --key="4,4" | tail -n 1 | grep -Eo '\.[a-z]*')
+        padding=$(objdump --header --section="$finalSection" "$xenEfi" | awk -v section="$finalSection" '$0 ~ section { printf("0x%016x\n", and(strtonum("0x"$3) + strtonum("0x"$4) + 0xfff, compl(0xfff)))};')
+        [ "$1" = "debug" ] && echo "               - padding: $padding"
+        objcopy \
+            --add-section .config="$tmpCfg" \
+            --change-section-vma .config="$padding" \
+            "$xenEfi" \
+            "$efiMountPoint"/EFI/nixos/"$xenGen".efi
+        [ "$1" = "debug" ] && echo -e "               - \e[1;32msuccessfully built\e[0m $xenGen.efi"
+        rm -f "$tmpCfg"
+
+        # Write `xen.conf`.
+        [ "$1" = "debug" ] && echo -ne "\e[1;34mxenBootBuilder:\e[0m writing $xenGen.conf to EFI System Partition..."
+        cat > "$efiMountPoint"/loader/entries/"$xenGen".conf << EOF
+title $title (with Xen Hypervisor)
+version $version
+efi /EFI/nixos/$xenGen.efi
+machine-id $machineID
+sort-key $sortKey
+EOF
+        [ "$1" = "debug" ] && echo -e "done."
+
+    # Sometimes, garbage collection weirdness causes a generation to still exist in
+    # the loader entries, but its Bootspec file was deleted. We consider such a
+    # generation to be invalid, but we don't write extra code to handle this
+    # situation, as supressing grep's error messages above is quite enough, and the
+    # error message below is still technically correct, as no Xen can be found in
+    # something that does not exist.
+    else
+        [ "$1" = "debug" ] && echo -e "                \e[1;33mwarning:\e[0m \e[1;31mno Xen found\e[0m in $gen."
+    fi
+done
+
+# Counterpart to the preGenerations array above. We use it to diff the
+# generations created/deleted when callled with the `info` argument.
+mapfile -t postGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
+
+# In the event the script does nothing, guide the user to debug, as it'll only
+# ever run when Xen is enabled, and it makes no sense to enable Xen and not have
+# any hypervisor boot entries.
+if ((${#postGenerations[@]} == 0)); then
+    case "$1" in
+        "default" | "info") echo "none found." && echo -e "If you believe this is an error, set the \e[1;34mvirtualisation.xen.boot.builderVerbosity\e[0m option to \e[1;34m\"debug\"\e[0m and rebuild to print debug logs." ;;
+        "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m wrote \e[1;31mno generations\e[0m. Most likely, there were no generations with a valid \e[1;34morg.xenproject.bootspec.v1\e[0m or \e[1;34morg.xenproject.bootspec.v2\e[0m entry." ;;
+    esac
+
+# If the script is successful, change the default boot, say "done.", write a
+# diff, or print the total files written, depending on the argument this script
+# was called with. We use some dumb dependencies here, like `diff` or `bat` for
+# colourisation, but they're only included  with the `info` argument.
+#
+# It's also fine to change the default here, as this runs after the
+# `systemd-boot-builder.py` script, which overwrites the file, and this script
+# does not run after an user disables the Xen module.
+else
+    sed --in-place 's/^default nixos-/default xen-/g' "$efiMountPoint"/loader/loader.conf
+    case "$1" in
+        "default" | "info") echo "done." ;;
+        "debug") echo -e "\e[1;34mxenBootBuilder:\e[0m \e[1;32msuccessfully wrote\e[0m the following generations:" && for debugGen in "${postGenerations[@]}"; do echo "                - $debugGen"; done ;;
+    esac
+    if [ "$1" = "info" ]; then
+        if [[ ${#preGenerations[@]} == "${#postGenerations[@]}" ]]; then
+            echo -e "\e[1;33mNo Change:\e[0m Xen Project Hypervisor boot entries were refreshed, but their contents are identical."
+        else
+            echo -e "\e[1;32mSuccess:\e[0m Changed the following boot entries:"
+            # We briefly unset errexit and pipefail here, as GNU diff has no option to not fail when files differ.
+            set +o errexit
+            set +o pipefail
+            diff <(echo "${preGenerations[*]}" | tr ' ' '\n') <(echo "${postGenerations[*]}" | tr ' ' '\n') -U 0 | grep --invert-match --extended-regexp '^(@@|---|\+\+\+).*' | sed '1{/^-$/d}' | bat --language diff --theme ansi --paging=never --plain
+            true
+            set -o errexit
+            set -o pipefail
+        fi
+    fi
+fi
diff --git a/nixos/modules/virtualisation/xen/dom0.nix b/nixos/modules/virtualisation/xen/dom0.nix
new file mode 100644
index 000000000000..014fb864da80
--- /dev/null
+++ b/nixos/modules/virtualisation/xen/dom0.nix
@@ -0,0 +1,943 @@
+# Xen Project Hypervisor (Dom0) support.
+
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (builtins) readFile;
+  inherit (lib.meta) hiPrio;
+  inherit (lib.modules) mkRemovedOptionModule mkRenamedOptionModule mkIf;
+  inherit (lib.options)
+    mkOption
+    mkEnableOption
+    literalExpression
+    mkPackageOption
+    ;
+  inherit (lib.types)
+    listOf
+    str
+    ints
+    lines
+    enum
+    path
+    submodule
+    addCheck
+    float
+    bool
+    int
+    nullOr
+    ;
+  inherit (lib.lists) optional optionals;
+  inherit (lib.strings) hasSuffix optionalString;
+  inherit (lib.meta) getExe;
+  inherit (lib.attrsets) optionalAttrs;
+  inherit (lib.trivial) boolToString;
+  inherit (lib.teams.xen) members;
+
+  cfg = config.virtualisation.xen;
+
+  xenBootBuilder = pkgs.writeShellApplication {
+    name = "xenBootBuilder";
+    runtimeInputs =
+      (with pkgs; [
+        binutils
+        coreutils
+        findutils
+        gawk
+        gnugrep
+        gnused
+        jq
+      ])
+      ++ optionals (cfg.boot.builderVerbosity == "info") (
+        with pkgs;
+        [
+          bat
+          diffutils
+        ]
+      );
+    runtimeEnv = {
+      efiMountPoint = config.boot.loader.efi.efiSysMountPoint;
+    };
+
+    # We disable SC2016 because we don't want to expand the regexes in the sed commands.
+    excludeShellChecks = [ "SC2016" ];
+
+    text = readFile ./xen-boot-builder.sh;
+  };
+in
+
+{
+  imports = [
+    (mkRemovedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "bridge"
+        "name"
+      ]
+      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
+    )
+    (mkRemovedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "bridge"
+        "address"
+      ]
+      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
+    )
+    (mkRemovedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "bridge"
+        "prefixLength"
+      ]
+      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
+    )
+    (mkRemovedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "bridge"
+        "forwardDns"
+      ]
+      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "qemu-package"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "qemu"
+        "package"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "package-qemu"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "qemu"
+        "package"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "stored"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "store"
+        "path"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "efi"
+        "bootBuilderVerbosity"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "boot"
+        "builderVerbosity"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "bootParams"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "boot"
+        "params"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "efi"
+        "path"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "boot"
+        "efi"
+        "path"
+      ]
+    )
+  ];
+
+  ## Interface ##
+
+  options.virtualisation.xen = {
+
+    enable = mkEnableOption "the Xen Project Hypervisor, a virtualisation technology defined as a *type-1 hypervisor*, which allows multiple virtual machines, known as *domains*, to run concurrently on the physical machine. NixOS runs as the privileged *Domain 0*. This option requires a reboot into a Xen kernel to take effect";
+
+    debug = mkEnableOption "Xen debug features for Domain 0. This option enables some hidden debugging tests and features, and should not be used in production";
+
+    trace = mkOption {
+      type = bool;
+      default = cfg.debug;
+      defaultText = literalExpression "false";
+      example = true;
+      description = "Whether to enable Xen debug tracing and logging for Domain 0.";
+    };
+
+    package = mkPackageOption pkgs "Xen Hypervisor" { default = [ "xen" ]; };
+
+    qemu = {
+      package = mkPackageOption pkgs "QEMU (with Xen Hypervisor support)" {
+        default = [ "qemu_xen" ];
+      };
+      pidFile = mkOption {
+        type = path;
+        default = "/run/xen/qemu-dom0.pid";
+        example = "/var/run/xen/qemu-dom0.pid";
+        description = "Path to the QEMU PID file.";
+      };
+    };
+
+    boot = {
+      params = mkOption {
+        default = [ ];
+        example = ''
+          [
+            "iommu=force:true,qinval:true,debug:true"
+            "noreboot=true"
+            "vga=ask"
+          ]
+        '';
+        type = listOf str;
+        description = ''
+          Xen Command Line parameters passed to Domain 0 at boot time.
+          Note: these are different from `boot.kernelParams`. See
+          the [Xen documentation](https://xenbits.xenproject.org/docs/unstable/misc/xen-command-line.html) for more information.
+        '';
+      };
+      builderVerbosity = mkOption {
+        type = enum [
+          "default"
+          "info"
+          "debug"
+          "quiet"
+        ];
+        default = "default";
+        example = "info";
+        description = ''
+          The boot entry builder script should be called with exactly one of the following arguments in order to specify its verbosity:
+
+          - `quiet` supresses all messages.
+
+          - `default` adds a simple "Installing Xen Project Hypervisor boot entries...done." message to the script.
+
+          - `info` is the same as `default`, but it also prints a diff with information on which generations were altered.
+            - This option adds two extra dependencies to the script: `diffutils` and `bat`.
+
+          - `debug` prints information messages for every single step of the script.
+
+          This option does not alter the actual functionality of the script, just the number of messages printed when rebuilding the system.
+        '';
+      };
+      bios = {
+        path = mkOption {
+          type = path;
+          default = "${cfg.package.boot}/${cfg.package.multiboot}";
+          defaultText = literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.multiboot}";
+          example = literalExpression "\${config.virtualisation.xen.package}/boot/xen-\${config.virtualisation.xen.package.version}";
+          description = ''
+            Path to the Xen `multiboot` binary used for BIOS booting.
+            Unless you're building your own Xen derivation, you should leave this
+            option as the default value.
+          '';
+        };
+      };
+      efi = {
+        path = mkOption {
+          type = path;
+          default = "${cfg.package.boot}/${cfg.package.efi}";
+          defaultText = literalExpression "\${config.virtualisation.xen.package.boot}/\${config.virtualisation.xen.package.efi}";
+          example = literalExpression "\${config.virtualisation.xen.package}/boot/efi/efi/nixos/xen-\${config.virtualisation.xen.package.version}.efi";
+          description = ''
+            Path to xen.efi. `pkgs.xen` is patched to install the xen.efi file
+            on `$boot/boot/xen.efi`, but an unpatched Xen build may install it
+            somewhere else, such as `$out/boot/efi/efi/nixos/xen.efi`. Unless
+            you're building your own Xen derivation, you should leave this
+            option as the default value.
+          '';
+        };
+      };
+    };
+
+    dom0Resources = {
+      maxVCPUs = mkOption {
+        default = 0;
+        example = 4;
+        type = ints.unsigned;
+        description = ''
+          Amount of virtual CPU cores allocated to Domain 0 on boot.
+          If set to 0, all cores are assigned to Domain 0, and
+          unprivileged domains will compete with Domain 0 for CPU time.
+        '';
+      };
+
+      memory = mkOption {
+        default = 0;
+        example = 512;
+        type = ints.unsigned;
+        description = ''
+          Amount of memory (in MiB) allocated to Domain 0 on boot.
+          If set to 0, all memory is assigned to Domain 0, and
+          unprivileged domains will compete with Domain 0 for free RAM.
+        '';
+      };
+
+      maxMemory = mkOption {
+        default = cfg.dom0Resources.memory;
+        defaultText = literalExpression "config.virtualisation.xen.dom0Resources.memory";
+        example = 1024;
+        type = ints.unsigned;
+        description = ''
+          Maximum amount of memory (in MiB) that Domain 0 can
+          dynamically allocate to itself. Does nothing if set
+          to the same amount as virtualisation.xen.memory, or
+          if that option is set to 0.
+        '';
+      };
+    };
+
+    domains = {
+      extraConfig = mkOption {
+        type = lines;
+        default = "";
+        example = ''
+          XENDOMAINS_SAVE=/persist/xen/save
+          XENDOMAINS_RESTORE=false
+          XENDOMAINS_CREATE_USLEEP=10000000
+        '';
+        description = ''
+          Options defined here will override the defaults for xendomains.
+          The default options can be seen in the file included from
+          /etc/default/xendomains.
+        '';
+      };
+    };
+
+    store = {
+      path = mkOption {
+        type = path;
+        default = "${cfg.package}/bin/oxenstored";
+        defaultText = literalExpression "\${config.virtualisation.xen.package}/bin/oxenstored";
+        example = literalExpression "\${config.virtualisation.xen.package}/bin/xenstored";
+        description = ''
+          Path to the Xen Store Daemon. This option is useful to
+          switch between the legacy C-based Xen Store Daemon, and
+          the newer OCaml-based Xen Store Daemon, `oxenstored`.
+        '';
+      };
+      type = mkOption {
+        type = enum [
+          "c"
+          "ocaml"
+        ];
+        default = if (hasSuffix "oxenstored" cfg.store.path) then "ocaml" else "c";
+        internal = true;
+        readOnly = true;
+        description = "Helper internal option that determines the type of the Xen Store Daemon based on cfg.store.path.";
+      };
+      settings = mkOption {
+        default = { };
+        example = {
+          enableMerge = false;
+          quota.maxWatchEvents = 2048;
+          quota.enable = true;
+          conflict.maxHistorySeconds = 0.12;
+          conflict.burstLimit = 15.0;
+          xenstored.log.file = "/dev/null";
+          xenstored.log.level = "info";
+        };
+        description = ''
+          The OCaml-based Xen Store Daemon configuration. This
+          option does nothing with the C-based `xenstored`.
+        '';
+        type = submodule {
+          options = {
+            pidFile = mkOption {
+              default = "/run/xen/xenstored.pid";
+              example = "/var/run/xen/xenstored.pid";
+              type = path;
+              description = "Path to the Xen Store Daemon PID file.";
+            };
+            testEAGAIN = mkOption {
+              default = cfg.debug;
+              defaultText = literalExpression "config.virtualisation.xen.debug";
+              example = true;
+              type = bool;
+              visible = false;
+              description = "Randomly fail a transaction with EAGAIN. This option is used for debugging purposes only.";
+            };
+            enableMerge = mkOption {
+              default = true;
+              example = false;
+              type = bool;
+              description = "Whether to enable transaction merge support.";
+            };
+            conflict = {
+              burstLimit = mkOption {
+                default = 5.0;
+                example = 15.0;
+                type = addCheck (
+                  float
+                  // {
+                    name = "nonnegativeFloat";
+                    description = "nonnegative floating point number, meaning >=0";
+                    descriptionClass = "nonRestrictiveClause";
+                  }
+                ) (n: n >= 0);
+                description = ''
+                  Limits applied to domains whose writes cause other domains' transaction
+                  commits to fail. Must include decimal point.
+
+                  The burst limit is the number of conflicts a domain can cause to
+                  fail in a short period; this value is used for both the initial and
+                  the maximum value of each domain's conflict-credit, which falls by
+                  one point for each conflict caused, and when it reaches zero the
+                  domain's requests are ignored.
+                '';
+              };
+              maxHistorySeconds = mkOption {
+                default = 5.0e-2;
+                example = 1.0;
+                type = addCheck (float // { description = "nonnegative floating point number, meaning >=0"; }) (
+                  n: n >= 0
+                );
+                description = ''
+                  Limits applied to domains whose writes cause other domains' transaction
+                  commits to fail. Must include decimal point.
+
+                  The conflict-credit is replenished over time:
+                  one point is issued after each conflict.maxHistorySeconds, so this
+                  is the minimum pause-time during which a domain will be ignored.
+                '';
+              };
+              rateLimitIsAggregate = mkOption {
+                default = true;
+                example = false;
+                type = bool;
+                description = ''
+                  If the conflict.rateLimitIsAggregate option is `true`, then after each
+                  tick one point of conflict-credit is given to just one domain: the
+                  one at the front of the queue. If `false`, then after each tick each
+                  domain gets a point of conflict-credit.
+
+                  In environments where it is known that every transaction will
+                  involve a set of nodes that is writable by at most one other domain,
+                  then it is safe to set this aggregate limit flag to `false` for better
+                  performance. (This can be determined by considering the layout of
+                  the xenstore tree and permissions, together with the content of the
+                  transactions that require protection.)
+
+                  A transaction which involves a set of nodes which can be modified by
+                  multiple other domains can suffer conflicts caused by any of those
+                  domains, so the flag must be set to `true`.
+                '';
+              };
+            };
+            perms = {
+              enable = mkOption {
+                default = true;
+                example = false;
+                type = bool;
+                description = "Whether to enable the node permission system.";
+              };
+              enableWatch = mkOption {
+                default = true;
+                example = false;
+                type = bool;
+                description = ''
+                  Whether to enable the watch permission system.
+
+                  When this is set to `true`, unprivileged guests can only get watch events
+                  for xenstore entries that they would've been able to read.
+
+                  When this is set to `false`, unprivileged guests may get watch events
+                  for xenstore entries that they cannot read. The watch event contains
+                  only the entry name, not the value.
+                  This restores behaviour prior to [XSA-115](https://xenbits.xenproject.org/xsa/advisory-115.html).
+                '';
+              };
+            };
+            quota = {
+              enable = mkOption {
+                default = true;
+                example = false;
+                type = bool;
+                description = "Whether to enable the quota system.";
+              };
+              maxEntity = mkOption {
+                default = 1000;
+                example = 1024;
+                type = ints.positive;
+                description = "Entity limit for transactions.";
+              };
+              maxSize = mkOption {
+                default = 2048;
+                example = 4096;
+                type = ints.positive;
+                description = "Size limit for transactions.";
+              };
+              maxWatch = mkOption {
+                default = 100;
+                example = 256;
+                type = ints.positive;
+                description = "Maximum number of watches by the Xenstore Watchdog.";
+              };
+              transaction = mkOption {
+                default = 10;
+                example = 50;
+                type = ints.positive;
+                description = "Maximum number of transactions.";
+              };
+              maxRequests = mkOption {
+                default = 1024;
+                example = 1024;
+                type = ints.positive;
+                description = "Maximum number of requests per transaction.";
+              };
+              maxPath = mkOption {
+                default = 1024;
+                example = 1024;
+                type = ints.positive;
+                description = "Path limit for the quota system.";
+              };
+              maxOutstanding = mkOption {
+                default = 1024;
+                example = 1024;
+                type = ints.positive;
+                description = "Maximum outstanding requests, i.e. in-flight requests / domain.";
+              };
+              maxWatchEvents = mkOption {
+                default = 1024;
+                example = 2048;
+                type = ints.positive;
+                description = "Maximum number of outstanding watch events per watch.";
+              };
+            };
+            persistent = mkOption {
+              default = false;
+              example = true;
+              type = bool;
+              description = "Whether to activate the filed base backend.";
+            };
+            xenstored = {
+              log = {
+                file = mkOption {
+                  default = "/var/log/xen/xenstored.log";
+                  example = "/dev/null";
+                  type = path;
+                  description = "Path to the Xen Store log file.";
+                };
+                level = mkOption {
+                  default = if cfg.trace then "debug" else null;
+                  defaultText = literalExpression "if (config.virtualisation.xen.trace == true) then \"debug\" else null";
+                  example = "error";
+                  type = nullOr (enum [
+                    "debug"
+                    "info"
+                    "warn"
+                    "error"
+                  ]);
+                  description = "Logging level for the Xen Store.";
+                };
+                # The hidden options below have no upstream documentation whatsoever.
+                # The nb* options appear to alter the log rotation behaviour, and
+                # the specialOps option appears to affect the Xenbus logging logic.
+                nbFiles = mkOption {
+                  default = 10;
+                  example = 16;
+                  type = int;
+                  visible = false;
+                  description = "Set `xenstored-log-nb-files`.";
+                };
+              };
+              accessLog = {
+                file = mkOption {
+                  default = "/var/log/xen/xenstored-access.log";
+                  example = "/var/log/security/xenstored-access.log";
+                  type = path;
+                  description = "Path to the Xen Store access log file.";
+                };
+                nbLines = mkOption {
+                  default = 13215;
+                  example = 16384;
+                  type = int;
+                  visible = false;
+                  description = "Set `access-log-nb-lines`.";
+                };
+                nbChars = mkOption {
+                  default = 180;
+                  example = 256;
+                  type = int;
+                  visible = false;
+                  description = "Set `acesss-log-nb-chars`.";
+                };
+                specialOps = mkOption {
+                  default = false;
+                  example = true;
+                  type = bool;
+                  visible = false;
+                  description = "Set `access-log-special-ops`.";
+                };
+              };
+              xenfs = {
+                kva = mkOption {
+                  default = "/proc/xen/xsd_kva";
+                  example = cfg.store.settings.xenstored.xenfs.kva;
+                  type = path;
+                  visible = false;
+                  description = ''
+                    Path to the Xen Store Daemon KVA location inside the XenFS pseudo-filesystem.
+                    While it is possible to alter this value, some drivers may be hardcoded to follow the default paths.
+                  '';
+                };
+                port = mkOption {
+                  default = "/proc/xen/xsd_port";
+                  example = cfg.store.settings.xenstored.xenfs.port;
+                  type = path;
+                  visible = false;
+                  description = ''
+                    Path to the Xen Store Daemon userspace port inside the XenFS pseudo-filesystem.
+                    While it is possible to alter this value, some drivers may be hardcoded to follow the default paths.
+                  '';
+                };
+              };
+            };
+            ringScanInterval = mkOption {
+              default = 20;
+              example = 30;
+              type = addCheck (
+                int
+                // {
+                  name = "nonzeroInt";
+                  description = "nonzero signed integer, meaning !=0";
+                  descriptionClass = "nonRestrictiveClause";
+                }
+              ) (n: n != 0);
+              description = ''
+                Perodic scanning for all the rings as a safenet for lazy clients.
+                Define the interval in seconds; set to a negative integer to disable.
+              '';
+            };
+          };
+        };
+      };
+    };
+  };
+
+  ## Implementation ##
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = pkgs.stdenv.hostPlatform.isx86_64;
+        message = "Xen is currently not supported on ${pkgs.stdenv.hostPlatform.system}.";
+      }
+      {
+        assertion =
+          config.boot.loader.systemd-boot.enable
+          || (config.boot ? lanzaboote) && config.boot.lanzaboote.enable
+          || config.boot.loader.limine.enable;
+        message = "Xen only supports booting on systemd-boot, Lanzaboote or Limine.";
+      }
+      {
+        assertion = config.boot.initrd.systemd.enable;
+        message = "Xen does not support the legacy script-based Stage 1 initrd.";
+      }
+      {
+        assertion = cfg.dom0Resources.maxMemory >= cfg.dom0Resources.memory;
+        message = ''
+          You have allocated more memory to dom0 than virtualisation.xen.dom0Resources.maxMemory
+          allows for. Please increase the maximum memory limit, or decrease the default memory allocation.
+        '';
+      }
+      {
+        assertion = cfg.debug -> cfg.trace;
+        message = "Xen's debugging features are enabled, but logging is disabled. This is most likely not what you want.";
+      }
+      {
+        assertion = cfg.store.settings.quota.maxWatchEvents >= cfg.store.settings.quota.maxOutstanding;
+        message = ''
+          Upstream Xen recommends that maxWatchEvents be equal to or greater than maxOutstanding,
+          in order to mitigate denial of service attacks from malicious frontends.
+        '';
+      }
+    ];
+
+    virtualisation.xen.boot.params =
+      optionals cfg.trace [
+        "loglvl=all"
+        "guest_loglvl=all"
+      ]
+      ++
+        optional (cfg.dom0Resources.memory != 0)
+          "dom0_mem=${toString cfg.dom0Resources.memory}M${
+            optionalString (
+              cfg.dom0Resources.memory != cfg.dom0Resources.maxMemory
+            ) ",max:${toString cfg.dom0Resources.maxMemory}M"
+          }"
+      ++ optional (
+        cfg.dom0Resources.maxVCPUs != 0
+      ) "dom0_max_vcpus=${toString cfg.dom0Resources.maxVCPUs}";
+
+    boot = {
+      kernelModules = [
+        "xen-evtchn"
+        "xen-gntdev"
+        "xen-gntalloc"
+        "xen-blkback"
+        "xen-netback"
+        "xen-pciback"
+        "evtchn"
+        "gntdev"
+        "netbk"
+        "blkbk"
+        "xen-scsibk"
+        "usbbk"
+        "pciback"
+        "xen-acpi-processor"
+        "blktap2"
+        "tun"
+        "netxen_nic"
+        "xen_wdt"
+        "xen-acpi-processor"
+        "xen-privcmd"
+        "xen-scsiback"
+        "xenfs"
+      ];
+
+      # The xenfs module is needed to mount /proc/xen.
+      initrd.kernelModules = [ "xenfs" ];
+
+      # Increase the number of loopback devices from the default (8),
+      # which is way too small because every VM virtual disk requires a
+      # loopback device.
+      extraModprobeConfig = ''
+        options loop max_loop=64
+      '';
+
+      # Xen Bootspec extension. This extension allows NixOS bootloaders to
+      # fetch the dom0 kernel paths and access the `cfg.boot.params` option.
+      bootspec.extensions = {
+        # Bootspec extension v1 is deprecated, and will be removed in 26.05
+        # It is present for backwards compatibility
+        "org.xenproject.bootspec.v1" = {
+          xen = cfg.boot.efi.path;
+          xenParams = cfg.boot.params;
+        };
+        # Bootspec extension v2 includes more detail,
+        # including supporting multiboot, and is the current supported
+        # bootspec extension
+        "org.xenproject.bootspec.v2" = {
+          efiPath = cfg.boot.efi.path;
+          multibootPath = cfg.boot.bios.path;
+          version = cfg.package.version;
+          params = cfg.boot.params;
+        };
+      };
+
+      # See the `xenBootBuilder` script in the main `let...in` statement of this file.
+      loader.systemd-boot.extraInstallCommands = ''
+        ${getExe xenBootBuilder} ${cfg.boot.builderVerbosity}
+      '';
+    };
+
+    # Domain 0 requires a pvops-enabled kernel.
+    # All NixOS kernels come with this enabled by default; this is merely a sanity check.
+    system.requiredKernelConfig = with config.lib.kernelConfig; [
+      (isYes "XEN")
+      (isYes "X86_IO_APIC")
+      (isYes "ACPI")
+      (isYes "XEN_DOM0")
+      (isYes "PCI_XEN")
+      (isYes "XEN_DEV_EVTCHN")
+      (isYes "XENFS")
+      (isYes "XEN_COMPAT_XENFS")
+      (isYes "XEN_SYS_HYPERVISOR")
+      (isYes "XEN_GNTDEV")
+      (isYes "XEN_BACKEND")
+      (isModule "XEN_NETDEV_BACKEND")
+      (isModule "XEN_BLKDEV_BACKEND")
+      (isModule "XEN_PCIDEV_BACKEND")
+      (isYes "XEN_BALLOON")
+      (isYes "XEN_SCRUB_PAGES")
+    ];
+
+    environment = {
+      systemPackages = [
+        cfg.package
+        (hiPrio cfg.qemu.package)
+      ];
+      etc =
+        # Set up Xen Domain 0 configuration files.
+        {
+          "xen/xl.conf".source = "${cfg.package}/etc/xen/xl.conf"; # TODO: Add options to configure xl.conf declaratively. It's worth considering making a new "xl value" type, as it could be reused to produce xl.cfg (domain definition) files.
+          "xen/scripts-xen" = {
+            source = "${cfg.package}/etc/xen/scripts/*";
+            target = "xen/scripts";
+          };
+          "default/xencommons".text = ''
+            source ${cfg.package}/etc/default/xencommons
+
+            XENSTORED="${cfg.store.path}"
+            QEMU_XEN="${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386}"
+            ${optionalString cfg.trace ''
+              XENSTORED_TRACE=yes
+              XENCONSOLED_TRACE=all
+            ''}
+          '';
+          "default/xendomains".text = ''
+            source ${cfg.package}/etc/default/xendomains
+
+            ${cfg.domains.extraConfig}
+          '';
+        }
+        # The OCaml-based Xen Store Daemon requires /etc/xen/oxenstored.conf to start.
+        // optionalAttrs (cfg.store.type == "ocaml") {
+          "xen/oxenstored.conf".text = ''
+            pid-file = ${cfg.store.settings.pidFile}
+            test-eagain = ${boolToString cfg.store.settings.testEAGAIN}
+            merge-activate = ${toString cfg.store.settings.enableMerge}
+            conflict-burst-limit = ${toString cfg.store.settings.conflict.burstLimit}
+            conflict-max-history-seconds = ${toString cfg.store.settings.conflict.maxHistorySeconds}
+            conflict-rate-limit-is-aggregate = ${toString cfg.store.settings.conflict.rateLimitIsAggregate}
+            perms-activate = ${toString cfg.store.settings.perms.enable}
+            perms-watch-activate = ${toString cfg.store.settings.perms.enableWatch}
+            quota-activate = ${toString cfg.store.settings.quota.enable}
+            quota-maxentity = ${toString cfg.store.settings.quota.maxEntity}
+            quota-maxsize = ${toString cfg.store.settings.quota.maxSize}
+            quota-maxwatch = ${toString cfg.store.settings.quota.maxWatch}
+            quota-transaction = ${toString cfg.store.settings.quota.transaction}
+            quota-maxrequests = ${toString cfg.store.settings.quota.maxRequests}
+            quota-path-max = ${toString cfg.store.settings.quota.maxPath}
+            quota-maxoutstanding = ${toString cfg.store.settings.quota.maxOutstanding}
+            quota-maxwatchevents = ${toString cfg.store.settings.quota.maxWatchEvents}
+            persistent = ${boolToString cfg.store.settings.persistent}
+            xenstored-log-file = ${cfg.store.settings.xenstored.log.file}
+            xenstored-log-level = ${
+              if isNull cfg.store.settings.xenstored.log.level then
+                "null"
+              else
+                cfg.store.settings.xenstored.log.level
+            }
+            xenstored-log-nb-files = ${toString cfg.store.settings.xenstored.log.nbFiles}
+            access-log-file = ${cfg.store.settings.xenstored.accessLog.file}
+            access-log-nb-lines = ${toString cfg.store.settings.xenstored.accessLog.nbLines}
+            acesss-log-nb-chars = ${toString cfg.store.settings.xenstored.accessLog.nbChars}
+            access-log-special-ops = ${boolToString cfg.store.settings.xenstored.accessLog.specialOps}
+            ring-scan-interval = ${toString cfg.store.settings.ringScanInterval}
+            xenstored-kva = ${cfg.store.settings.xenstored.xenfs.kva}
+            xenstored-port = ${cfg.store.settings.xenstored.xenfs.port}
+          '';
+        };
+    };
+
+    # Xen provides udev rules.
+    services.udev.packages = [ cfg.package ];
+
+    systemd = {
+      # Xen provides systemd units.
+      packages = [ cfg.package ];
+
+      mounts = [
+        {
+          description = "Mount /proc/xen files";
+          what = "xenfs";
+          where = "/proc/xen";
+          type = "xenfs";
+          unitConfig = {
+            ConditionPathExists = "/proc/xen";
+            RefuseManualStop = "true";
+          };
+        }
+      ];
+
+      services = {
+
+        # While this service is installed by the `xen` package, it shouldn't be used in dom0.
+        xendriverdomain.enable = false;
+
+        xenstored = {
+          wantedBy = [ "multi-user.target" ];
+          preStart = ''
+            export XENSTORED_ROOTDIR="/var/lib/xenstored"
+            rm -f "$XENSTORED_ROOTDIR"/tdb* &>/dev/null
+            mkdir -p /var/{run,log,lib}/xen
+          '';
+        };
+
+        xen-init-dom0 = {
+          restartIfChanged = false;
+          wantedBy = [ "multi-user.target" ];
+        };
+
+        xen-qemu-dom0-disk-backend = {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            PIDFile = cfg.qemu.pidFile;
+            ExecStart = ''
+              ${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386} \
+              -xen-domid 0 -xen-attach -name dom0 -nographic -M xenpv \
+              -daemonize -monitor /dev/null -serial /dev/null -parallel \
+              /dev/null -nodefaults -no-user-config -pidfile \
+              ${cfg.qemu.pidFile}
+            '';
+          };
+        };
+
+        xenconsoled.wantedBy = [ "multi-user.target" ];
+
+        xen-watchdog = {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            RestartSec = "1";
+            Restart = "on-failure";
+          };
+        };
+
+        xendomains = {
+          restartIfChanged = false;
+          path = [
+            cfg.package
+            cfg.qemu.package
+          ];
+          preStart = "mkdir -p /var/lock/subsys -m 755";
+          wantedBy = [ "multi-user.target" ];
+        };
+      };
+    };
+  };
+  meta.maintainers = members;
+}
diff --git a/nixos/modules/virtualisation/xen/domU.nix b/nixos/modules/virtualisation/xen/domU.nix
new file mode 100644
index 000000000000..9c0045e8f8cc
--- /dev/null
+++ b/nixos/modules/virtualisation/xen/domU.nix
@@ -0,0 +1,23 @@
+# Common configuration for Xen DomU NixOS virtual machines.
+
+{ ... }:
+
+{
+  boot.loader.grub.device = "nodev";
+
+  boot.initrd.kernelModules = [
+    "xen-blkfront"
+    "xen-tpmfront"
+    "xen-kbdfront"
+    "xen-fbfront"
+    "xen-netfront"
+    "xen-pcifront"
+    "xen-scsifront"
+  ];
+
+  # Send syslog messages to the Xen console.
+  services.syslogd.tty = "hvc0";
+
+  # Don't run ntpd, since we should get the correct time from Dom0.
+  services.timesyncd.enable = false;
+}
