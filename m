From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 07 Jul 2025 10:38:14 +0000
Message-ID: <264454.c3044408047@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-3044408047
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s my initial attempt at packaging it but I’ve never packaged a Nix package before. I haven't tested any of the premium features yet, but the free features appear to work, although I've only tested them for one day so far.

One issue that remains is relocating the files that need to be in the same directory, as specified by the developer. These files include portmaster-core, portmaster, portmaster.zip, and assets.zip. On standard Linux distributions (not NixOS), these files are saved to /usr/lib/portmaster/, and the service functions correctly when I placed them there on NixOS. However, when I attempt to move them to a different location, such as ${cfg.package}/usr/lib/portmaster/, portmaster stops working. This may be due to an error on my part.

Here are the files:

module.nix:
```nix
{ config, lib, pkgs, ... }:

let cfg = config.services.portmaster;
in {
  options.services.portmaster = with lib; {
    enable = mkEnableOption "Portmaster application firewall";

    package = mkPackageOption pkgs "portmaster" { };

    devmode.enable = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Enable development mode. This makes the Portmaster UI available at 127.0.0.1:817.
      '';
    };

    extraArgs = mkOption {
      type = types.listOf types.str;
      default = [ ];
      description = ''
        Extra command-line arguments to pass to portmaster-core.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

    boot.kernelModules = [ "netfilter_queue" ];

    systemd.tmpfiles.rules = [
      "d /var/lib/portmaster 0755 root root -"
      "d /var/lib/portmaster/logs 0755 root root -"
      "d /var/lib/portmaster/download_binaries 0755 root root -"
      "d /var/lib/portmaster/updates 0755 root root -"
      "d /var/lib/portmaster/databases 0755 root root -"
      "d /var/lib/portmaster/databases/icons 0755 root root -"
      "d /var/lib/portmaster/config 0755 root root -"
      "d /var/lib/portmaster/intel 0755 root root -"
      "d /usr/lib/portmaster 0755 root root -"
      "L+ /usr/lib/portmaster/portmaster-core - - - - ${cfg.package}/usr/lib/portmaster/portmaster-core"
      "L+ /usr/lib/portmaster/portmaster - - - - ${cfg.package}/usr/lib/portmaster/portmaster"
      "L+ /usr/lib/portmaster/portmaster.zip - - - - ${cfg.package}/usr/lib/portmaster/portmaster.zip"
      "L+ /usr/lib/portmaster/assets.zip - - - - ${cfg.package}/usr/lib/portmaster/assets.zip"
    ];

    systemd.services.portmaster = {
      description = "Portmaster by Safing";
      documentation = [ "https://safing.io" "https://docs.safing.io" ];
      before = [ "nss-lookup.target" "network.target" "shutdown.target" ];
      after = [ "systemd-networkd.service" "systemd-tmpfiles-setup.service" ];
      conflicts = [ "shutdown.target" "firewalld.service" ];
      wants = [ "nss-lookup.target" ];
      wantedBy = [ "multi-user.target" ];
      requires = [ "systemd-tmpfiles-setup.service" ];

      preStart = ''
        if [ ! -e "/usr/lib/portmaster/portmaster-core" ]; then
          echo "Creating portmaster symlinks manually..."
          mkdir -p /usr/lib/portmaster
          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster-core /usr/lib/portmaster/portmaster-core
          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster /usr/lib/portmaster/portmaster
          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster.zip /usr/lib/portmaster/portmaster.zip
          ln -sf ${cfg.package}/usr/lib/portmaster/assets.zip /usr/lib/portmaster/assets.zip
        fi

        if [ ! -f "/var/lib/portmaster/intel/index.json" ]; then
          echo "Copying initial intel data..."
          if [ -d "${cfg.package}/var/lib/portmaster/intel" ]; then
            cp -r ${cfg.package}/var/lib/portmaster/intel/* /var/lib/portmaster/intel/ || true
          else
            echo "Warning: No intel data found in package"
          fi
        fi
      '';

      script = let
        baseArgs = [
          "/usr/lib/portmaster/portmaster-core"
          "--log-dir=/var/lib/portmaster/logs"
        ];
        devmodeArgs = lib.optional cfg.devmode.enable "--devmode";
        allArgs = baseArgs ++ devmodeArgs ++ [ "--" ] ++ cfg.extraArgs;
      in lib.concatStringsSep " " allArgs;

      postStop = ''
        /usr/lib/portmaster/portmaster-core recover-iptables || echo "Iptables cleanup completed"
      '';

      serviceConfig = {
        Type = "simple";
        Restart = "on-failure";
        RestartSec = "10";
        RestartPreventExitStatus = "24";
        User = "root";
        Group = "root";
        LockPersonality = true;
        MemoryDenyWriteExecute = true;
        MemoryLow = "2G";
        NoNewPrivileges = true;
        PrivateTmp = true;
        PIDFile = "/var/lib/portmaster/core-lock.pid";
        StateDirectory = "portmaster";
        WorkingDirectory = "/var/lib/portmaster";
        ProtectSystem = true;
        ReadWritePaths = [ "/usr/lib/portmaster" "/var/lib/portmaster" ];
        ProtectHome = "read-only";
        ProtectKernelTunables = true;
        ProtectKernelLogs = true;
        ProtectControlGroups = true;
        PrivateDevices = true;
        RestrictNamespaces = true;
        AmbientCapabilities = [
          "cap_chown"
          "cap_kill"
          "cap_net_admin"
          "cap_net_bind_service"
          "cap_net_broadcast"
          "cap_net_raw"
          "cap_sys_module"
          "cap_sys_ptrace"
          "cap_dac_override"
          "cap_fowner"
          "cap_fsetid"
          "cap_sys_resource"
          "cap_bpf"
          "cap_perfmon"
        ];
        CapabilityBoundingSet = [
          "cap_chown"
          "cap_kill"
          "cap_net_admin"
          "cap_net_bind_service"
          "cap_net_broadcast"
          "cap_net_raw"
          "cap_sys_module"
          "cap_sys_ptrace"
          "cap_dac_override"
          "cap_fowner"
          "cap_fsetid"
          "cap_sys_resource"
          "cap_bpf"
          "cap_perfmon"
        ];
        RestrictAddressFamilies =
          [ "AF_UNIX" "AF_NETLINK" "AF_INET" "AF_INET6" ];
        Environment = [ "LOGLEVEL=info" "PORTMASTER_ARGS=" ];
        EnvironmentFile = [ "-/etc/default/portmaster" ];
      };
    };

    networking.firewall.allowedTCPPorts = lib.optional cfg.devmode.enable 817;

    boot.kernel.sysctl = {
      "net.ipv4.ip_forward" = 1;
      "net.ipv6.conf.all.forwarding" = 1;
    };
  };
}
```

package.nix:
```nix
{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, glib, gtk3, cairo
, pango, gdk-pixbuf, atk, webkitgtk_4_1, libsoup_3, openssl, curl, systemd
, iptables, iproute2, xorg, alsa-lib, nss, nspr, at-spi2-atk, cups, dbus, expat
, fontconfig, freetype, zlib, pkgs, libayatana-appindicator }:

stdenv.mkDerivation rec {
  pname = "portmaster";
  version = "2.0.22";

  src = fetchurl {
    url =
      "https://updates.safing.io/latest/linux_amd64/packages/Portmaster_${version}_amd64.deb";
    sha256 =
      "sha256-D0fpXVM6X3pxZozh6bXvvpu4K7hI4sq9SXhvQGvr0Go="; # pragma: allowlist secret
  };

  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper pkgs.unzip ];

  buildInputs = [
    glib
    gtk3
    cairo
    pango
    gdk-pixbuf
    atk
    webkitgtk_4_1
    libsoup_3
    openssl
    curl
    systemd
    xorg.libX11
    xorg.libXcomposite
    xorg.libXcursor
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXrender
    xorg.libXtst
    xorg.libXrandr
    xorg.libXScrnSaver
    xorg.libxcb
    alsa-lib
    nss
    nspr
    at-spi2-atk
    cups
    dbus
    expat
    fontconfig
    freetype
    zlib
    libayatana-appindicator
  ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    # Create directories matching AUR structure
    mkdir -p $out/usr/lib/portmaster
    mkdir -p $out/bin
    mkdir -p $out/usr/lib/systemd/system
    mkdir -p $out/var/lib/portmaster/intel

    # Install core binary in usr/lib/portmaster
    install -m755 usr/lib/portmaster/portmaster-core $out/usr/lib/portmaster/

    # Install GUI binary from usr/bin to usr/lib/portmaster (AUR structure)
    install -m755 usr/bin/portmaster $out/usr/lib/portmaster/

    # Install archives in usr/lib/portmaster
    install -m644 usr/lib/portmaster/portmaster.zip $out/usr/lib/portmaster/
    install -m644 usr/lib/portmaster/assets.zip $out/usr/lib/portmaster/

    # Create symlinks in bin for PATH access
    ln -s $out/usr/lib/portmaster/portmaster-core $out/bin/portmaster-core
    ln -s $out/usr/lib/portmaster/portmaster $out/bin/portmaster

    # Copy data files
    cp -r var/lib/portmaster/intel/* $out/var/lib/portmaster/intel/

    # Copy desktop files and icons
    mkdir -p $out/share/applications
    mkdir -p $out/share/icons
    cp usr/share/applications/Portmaster.desktop $out/share/applications/
    cp -r usr/share/icons/* $out/share/icons/

    # Copy autostart file
    mkdir -p $out/share/autostart
    cp etc/xdg/autostart/portmaster.desktop $out/share/autostart/

    cp usr/lib/systemd/system/portmaster.service $out/usr/lib/systemd/system/

    runHook postInstall
  '';

  postFixup = ''
    # Wrap binaries in their actual location (usr/lib/portmaster)
    for binary in $out/usr/lib/portmaster/portmaster*; do
      if [ -f "$binary" ] && [ -x "$binary" ]; then
        echo "Wrapping binary: $binary"
        wrapProgram "$binary" \
          --prefix PATH : ${
            lib.makeBinPath [ systemd iptables iproute2 pkgs.coreutils ]
          } \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
      fi
    done
  '';

  meta = with lib; {
    description = "Free and open-source application firewall";
    homepage = "https://safing.io/portmaster/";
    license = licenses.agpl3Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ WitteShadovv ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
  };
}
```

Feel free to test and improve it! :)
