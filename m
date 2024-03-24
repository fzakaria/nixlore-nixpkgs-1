From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Sun, 24 Mar 2024 22:43:45 +0000
Message-ID: <298757.patch.a521fec1bf29@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/a521fec1bf292ba1909a19b15bbc678aae6a5703
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check_esxi_hardware/default.nix           | 37 +++++++++
 .../nagios-plugins/check_openvpn/default.nix  | 23 ++++++
 .../nagios-plugins/check_smartmon/default.nix | 43 +++++++++++
 .../nagios-plugins/check_ssl_cert/default.nix | 52 +++++++++++++
 .../nagios-plugins/check_systemd/default.nix  | 38 +++++++++
 .../nagios-plugins/check_uptime/default.nix   | 26 +++++++
 .../nagios-plugins/check_wmi_plus/default.nix | 77 +++++++++++++++++++
 .../check_wmi_plus/wmiplus_fix_manpage.patch  | 40 ++++++++++
 .../nagios-plugins/check_zfs/default.nix      | 45 +++++++++++
 .../monitoring/nagios-plugins/default.nix     |  7 ++
 .../nagios-plugins/labs_consol_de/default.nix | 77 +++++++++++++++++++
 .../monitoring/nagios-plugins/plugins.nix     | 14 ++++
 .../nagios/plugins/check_ssl_cert.nix         | 52 -------------
 .../nagios/plugins/check_systemd.nix          | 38 ---------
 .../monitoring/nagios/plugins/smartmon.nix    | 43 -----------
 .../servers/monitoring/nagios/plugins/zfs.nix | 45 -----------
 pkgs/servers/monitoring/plugins/esxi.nix      | 37 ---------
 .../monitoring/plugins/labs_consol_de.nix     | 77 -------------------
 pkgs/servers/monitoring/plugins/openvpn.nix   | 23 ------
 pkgs/servers/monitoring/plugins/uptime.nix    | 26 -------
 .../monitoring/plugins/wmiplus/default.nix    | 77 -------------------
 .../plugins/wmiplus/wmiplus_fix_manpage.patch | 40 ----------
 pkgs/top-level/aliases.nix                    | 11 +++
 pkgs/top-level/all-packages.nix               | 23 +-----
 24 files changed, 492 insertions(+), 479 deletions(-)
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/wmiplus_fix_manpage.patch
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/plugins.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/plugins/check_systemd.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/plugins/smartmon.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/plugins/zfs.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/esxi.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/labs_consol_de.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/openvpn.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/uptime.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/wmiplus/default.nix
 delete mode 100644 pkgs/servers/monitoring/plugins/wmiplus/wmiplus_fix_manpage.patch

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
new file mode 100644
index 000000000000..85192c0174d1
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
@@ -0,0 +1,37 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+let
+  bName = "check_esxi_hardware";
+
+in python3Packages.buildPythonApplication rec {
+  pname = lib.replaceStrings [ "_" ] [ "-" ] bName;
+  version = "20200710";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner  = "Napsty";
+    repo   = bName;
+    rev    = version;
+    sha256 = "EC6np/01S+5SA2H9z5psJ9Pq/YoEyGdHL9wHUKKsNas=";
+  };
+
+  dontBuild = true;
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ${bName}.py $out/bin/${bName}
+    install -Dm644 -t $out/share/doc/${pname} README.md
+
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = with python3Packages; [ pywbem requests setuptools ];
+
+  meta = with lib; {
+    homepage = "https://www.claudiokuenzler.com/nagios-plugins/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix
new file mode 100644
index 000000000000..c285a3cd760c
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_openvpn/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "check_openvpn";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "liquidat";
+    repo = "nagios-icinga-openvpn";
+    rev = version;
+    sha256 = "1vz3p7nckc5k5f06nm1xfzpykhyndh2dzyagmifrzg5k478p1lpm";
+  };
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Nagios/icinga/sensu check plugin for OpenVPN";
+    mainProgram = "check_openvpn";
+    license = licenses.mit;
+    maintainers = with maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
new file mode 100644
index 000000000000..ddf13f97a58c
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_smartmon/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, smartmontools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "check_smartmon";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner  = "driehuis";
+    repo   = "Nagios_check_smartmon";
+    rev    = version;
+    sha256 = "tiIeFiHdDgqoeznk9XdCE7owIMnnsQ0fmtj8foFoUD8=";
+  };
+
+  buildInputs = [
+    (python3.withPackages (pp: [ pp.psutil ]))
+    smartmontools
+  ];
+
+  postPatch = ''
+    patchShebangs check_smartmon.py
+    substituteInPlace check_smartmon.py \
+      --replace '"/usr/sbin/smartctl"' '"${smartmontools}/bin/smartctl"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 check_smartmon.py $out/bin/check_smartmon
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Nagios-Plugin that uses smartmontools to check disk health status and temperature";
+    mainProgram = "check_smartmon";
+    homepage = "https://github.com/driehuis/Nagios_check_smartmon";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ mariaa144 ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
new file mode 100644
index 000000000000..a8043d57148a
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, bc
+, bind # host and dig binary
+, coreutils # date and timeout binary
+, curl
+, fetchFromGitHub
+, file
+, iproute2
+, makeWrapper
+, netcat-gnu
+, nmap
+, openssl
+, python3
+, which
+}:
+
+stdenv.mkDerivation rec {
+  pname = "check_ssl_cert";
+  version = "2.84.4";
+
+  src = fetchFromGitHub {
+    owner = "matteocorti";
+    repo = "check_ssl_cert";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HVif2pjVumrf2YFSHbNiL9pfXy8XNeXHRgaIlx/Tzds=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  makeFlags = [
+    "DESTDIR=$(out)/bin"
+    "MANDIR=$(out)/share/man"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/check_ssl_cert \
+      --prefix PATH : "${lib.makeBinPath ([ openssl file which curl bc coreutils bind nmap netcat-gnu python3 ] ++ lib.optional stdenv.hostPlatform.isLinux iproute2) }"
+  '';
+
+  meta = with lib; {
+    description = "Nagios plugin to check the CA and validity of an X.509 certificate";
+    mainProgram = "check_ssl_cert";
+    homepage = "https://github.com/matteocorti/check_ssl_cert";
+    changelog = "https://github.com/matteocorti/check_ssl_cert/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fab ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
new file mode 100644
index 000000000000..fe1500d53f54
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
@@ -0,0 +1,38 @@
+{ fetchFromGitHub, python3Packages, lib }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "check_systemd";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Josef-Friedrich";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "11sc0gycxzq1vfvin501jnwnky2ky6ns64yjiw8vq9vmkbf8nni6";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ nagiosplugin ];
+
+  postInstall = ''
+    # check_systemd is only a broken stub calling check_systemd.py
+    mv $out/bin/check_systemd{.py,}
+  '';
+
+  # the test scripts run ./check_systemd.py and check_systemd. Patch to
+  # the installed, patchShebanged executable in $out/bin
+  preCheck = ''
+    find test -name "*.py" -execdir sed -i "s@./check_systemd.py@$out/bin/check_systemd@" '{}' ";"
+    export PATH=$PATH:$out/bin
+  '';
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Nagios / Icinga monitoring plugin to check systemd for failed units";
+    mainProgram = "check_systemd";
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/Josef-Friedrich/check_systemd/releases";
+    maintainers = with maintainers; [ symphorien ];
+    license = licenses.lgpl2Only;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
new file mode 100644
index 000000000000..2434599ac1f3
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation {
+  pname = "check_uptime";
+  version = "20161112";
+
+  src = fetchFromGitHub {
+    owner  = "madrisan";
+    repo   = "nagios-plugins-uptime";
+    rev    = "51822dacd1d404b3eabf3b4984c64b2475ed6f3b";
+    sha256 = "18q9ibzqn97dsyr9xs3w9mqk80nmmfw3kcjidrdsj542amlsycyk";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  enableParallelBuilding = true;
+
+  postInstall = "ln -sr $out/libexec $out/bin";
+
+  meta = with lib; {
+    description = "Uptime check plugin for Sensu/Nagios/others";
+    homepage    = "https://github.com/madrisan/nagios-plugins-uptime";
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
new file mode 100644
index 000000000000..fc0976116820
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
@@ -0,0 +1,77 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages, txt2man
+, monitoring-plugins
+, wmic-bin ? null }:
+
+stdenv.mkDerivation rec {
+  pname = "check_wmi_plus";
+  version = "1.65";
+
+  # We fetch from github.com instead of the proper upstream as nix-build errors
+  # out with 406 when trying to fetch the sources
+  src = fetchFromGitHub {
+    owner = "speartail";
+    repo = "checkwmiplus";
+    rev = "v${version}";
+    sha256 = "1as0iyhy4flpm37mb7lvah7rnd6ax88appjm1icwhy7iq03wi8pl";
+  };
+
+  patches = [
+    ./wmiplus_fix_manpage.patch
+  ];
+
+  propagatedBuildInputs = with perlPackages; [
+    BHooksEndOfScope ClassDataInheritable ClassInspector ClassSingleton
+    ConfigIniFiles DateTime DateTimeLocale DateTimeTimeZone DevelStackTrace
+    EvalClosure ExceptionClass FileShareDir ModuleImplementation ModuleRuntime
+    MROCompat namespaceautoclean namespaceclean NumberFormat PackageStash
+    ParamsValidate ParamsValidationCompiler RoleTiny Specio
+    SubExporterProgressive SubIdentify TryTiny
+  ];
+
+  nativeBuildInputs = [ makeWrapper txt2man ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false; # no checks
+
+  postPatch = ''
+    substituteInPlace check_wmi_plus.pl \
+      --replace /usr/bin/wmic                      ${wmic-bin}/bin/wmic \
+      --replace /etc/check_wmi_plus                $out/etc/check_wmi_plus \
+      --replace /opt/nagios/bin/plugins            $out/etc/check_wmi_plus \
+      --replace /usr/lib/nagios/plugins            ${monitoring-plugins}/libexec \
+      --replace '$base_dir/check_wmi_plus_help.pl' "$out/bin/check_wmi_plus_help.pl"
+
+    for f in *.pl ; do
+      substituteInPlace $f --replace /usr/bin/perl ${perlPackages.perl}/bin/perl
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin *.pl
+    install -Dm644 -t $out/share/doc/${pname} *.txt
+    cp -r etc $out/
+
+    runHook postInstall
+  '';
+
+  # 1. we need to wait until the main binary has been fixed up with proper perl paths before we can run it to generate the man page
+  # 2. txt2man returns exit code 3 even if it works, so we add the || true bit
+  postFixup = ''
+    wrapProgram $out/bin/check_wmi_plus.pl \
+      --set PERL5LIB "${perlPackages.makePerlPath propagatedBuildInputs}"
+
+    mkdir -p $out/share/man/man1
+    $out/bin/check_wmi_plus.pl --help | txt2man -d 1970-01-01 -s 1 -t check_wmi_plus -r "Check WMI Plus ${version}" > $out/share/man/man1/check_wmi_plus.1 || true
+    gzip $out/share/man/man1/check_wmi_plus.1
+  '';
+
+  meta = with lib; {
+    description = "Sensu/nagios plugin using WMI to query Windows hosts";
+    homepage = "http://edcint.co.nz/checkwmiplus";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/wmiplus_fix_manpage.patch b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/wmiplus_fix_manpage.patch
new file mode 100644
index 000000000000..16e81d1014d2
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/wmiplus_fix_manpage.patch
@@ -0,0 +1,40 @@
+diff --git a/check_wmi_plus.makeman.sh b/check_wmi_plus.makeman.sh
+index 38dc7a4..3fe4369 100755
+--- a/check_wmi_plus.makeman.sh
++++ b/check_wmi_plus.makeman.sh
+@@ -19,15 +19,6 @@ mkdir -p "$manpage_dir/man1"
+ # the full path to the manpage file
+ manfile="$manpage_dir/man1/check_wmi_plus.1"
+ 
+-# if we are not running in a terminal then only show the text-based help
+-if [ ! -t 0 ]; then
+-   # we are not running in a terminal
+-   echo "Not running in a terminal - showing text-based help"
+-   echo
+-   exec $check_wmi_plus_text_help
+-fi
+-
+-
+ usage()
+ {
+ cat << EOT
+diff --git a/check_wmi_plus_help.pl b/check_wmi_plus_help.pl
+index 3440db2..2982da2 100755
+--- a/check_wmi_plus_help.pl
++++ b/check_wmi_plus_help.pl
+@@ -24,7 +24,7 @@ if ($opt_help) {
+       # we have the script to make the manpage and have not been asked to show text only help
+       exec ("$make_manpage_script \"$0 --itexthelp\" \"$manpage_dir\"") or print STDERR "couldn't exec $make_manpage_script: $!";
+    } else {
+-      print "Warning: Can not access/execute Manpage script ($make_manpage_script).\nShowing help in text-only format.\n\n";
++     # print "Warning: Can not access/execute Manpage script ($make_manpage_script).\nShowing help in text-only format.\n\n";
+    }
+ }
+ 
+@@ -692,4 +692,4 @@ show_ini_help_overview(1);
+ finish_program($ERRORS{'UNKNOWN'});
+ }
+ 
+-1;
+\ No newline at end of file
++1;
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix
new file mode 100644
index 000000000000..0ec84722d201
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, zfs
+, sudo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "check_zfs";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "zlacelle";
+    repo = "nagios_check_zfs_linux";
+    rev = version;
+    sha256 = "gPLCNt6hp4E94s9/PRgsnBN5XXQQ+s2MGcgRFeknXg4=";
+  };
+
+  buildInputs = [ python3 zfs sudo ];
+
+  postPatch = ''
+    patchShebangs check_zfs.py
+    substituteInPlace check_zfs.py \
+      --replace "'/usr/bin/sudo'" "'${sudo}/bin/sudo'" \
+      --replace "'/sbin/zpool'" "'${zfs}/bin/zpool'" \
+      --replace "'/sbin/zfs'" "'${zfs}/bin/zfs'"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 check_zfs.py $out/bin/check_zfs
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Check the health, capacity, fragmentation, and other things for use with Nagios monitoring";
+    mainProgram = "check_zfs";
+    homepage = "https://github.com/zlacelle/nagios_check_zfs_linux";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mariaa144 ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/default.nix b/pkgs/servers/monitoring/nagios-plugins/default.nix
new file mode 100644
index 000000000000..d388c3c58688
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/default.nix
@@ -0,0 +1,7 @@
+{ newScope, pkgs }:
+
+let
+  callPackage = newScope (pkgs // plugins);
+  plugins = import ./plugins.nix { inherit callPackage; };
+in
+plugins
diff --git a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
new file mode 100644
index 000000000000..12089090d3bd
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
@@ -0,0 +1,77 @@
+{ lib, stdenv, fetchFromGitHub, fetchurl, autoreconfHook, makeWrapper
+, perlPackages, coreutils, gnused, gnugrep }:
+
+let
+  glplugin = fetchFromGitHub {
+    owner = "lausser";
+    repo   = "GLPlugin";
+    rev    = "ef3107f01afe55fad5452e64ac5bbea00b18a8d5";
+    sha256 = "047fwrycsl2vmpi4wl46fs6f8y191d6qc9ms5rvmrj1dm2r828ws";
+  };
+
+  generic = { pname, version, sha256, description, buildInputs, ... }:
+  stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      url = "https://labs.consol.de/assets/downloads/nagios/${pname}-${version}.tar.gz";
+      inherit sha256;
+    };
+
+    buildInputs = [ perlPackages.perl ] ++ buildInputs;
+
+    nativeBuildInputs = [ autoreconfHook makeWrapper ];
+
+    prePatch = ''
+      rm -rf GLPlugin
+      ln -s ${glplugin} GLPlugin
+      substituteInPlace plugins-scripts/Makefile.am \
+        --replace /bin/cat  ${lib.getBin coreutils}/bin/cat \
+        --replace /bin/echo ${lib.getBin coreutils}/bin/echo \
+        --replace /bin/grep ${lib.getBin gnugrep}/bin/grep \
+        --replace /bin/sed  ${lib.getBin gnused}/bin/sed
+    '';
+
+    postInstall = ''
+      test -d $out/libexec && ln -sr $out/libexec $out/bin
+    '';
+
+    postFixup = ''
+      for f in $out/bin/* ; do
+        wrapProgram $f --prefix PERL5LIB : $PERL5LIB
+      done
+    '';
+
+    meta = {
+      homepage    = "https://labs.consol.de/";
+      license     = lib.licenses.gpl2Only;
+      maintainers = with lib.maintainers; [ peterhoeg ];
+      inherit description;
+    };
+  };
+
+in {
+  check_mssql_health = generic {
+    pname       = "check_mssql_health";
+    version     = "2.6.4.15";
+    sha256      = "12z0b3c2p18viy7s93r6bbl8fvgsqh80136d07118qhxshp1pwxg";
+    description = "Check plugin for Microsoft SQL Server";
+    buildInputs = [ perlPackages.DBDsybase ];
+  };
+
+  check_nwc_health = generic {
+    pname       = "check_nwc_health";
+    version     = "7.10.0.6";
+    sha256      = "092rhaqnk3403z0y60x38vgh65gcia3wrd6gp8mr7wszja38kxv2";
+    description = "Check plugin for network equipment";
+    buildInputs = [ perlPackages.NetSNMP ];
+  };
+
+  check_ups_health = generic {
+    pname       = "check_ups_health";
+    version     = "2.8.3.3";
+    sha256      = "0qc2aglppwr9ms4p53kh9nr48625sqrbn46xs0k9rx5sv8hil9hm";
+    description = "Check plugin for UPSs";
+    buildInputs = [ perlPackages.NetSNMP ];
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/plugins.nix b/pkgs/servers/monitoring/nagios-plugins/plugins.nix
new file mode 100644
index 000000000000..e4adccaa10e0
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/plugins.nix
@@ -0,0 +1,14 @@
+{ callPackage }:
+
+{
+  check_esxi_hardware = callPackage ./check_esxi_hardware { };
+  check_openvpn = callPackage ./check_openvpn { };
+  check_smartmon = callPackage ./check_smartmon { };
+  check_ssl_cert = callPackage ./check_ssl_cert { };
+  check_systemd = callPackage ./check_systemd { };
+  check_uptime = callPackage ./check_uptime { };
+  check_wmi_plus = callPackage ./check_wmi_plus { };
+  check_zfs = callPackage ./check_zfs { };
+
+  inherit (callPackage ./labs_consol_de { }) check_mssql_health check_nwc_health check_ups_health;
+}
diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
deleted file mode 100644
index a8043d57148a..000000000000
--- a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, bc
-, bind # host and dig binary
-, coreutils # date and timeout binary
-, curl
-, fetchFromGitHub
-, file
-, iproute2
-, makeWrapper
-, netcat-gnu
-, nmap
-, openssl
-, python3
-, which
-}:
-
-stdenv.mkDerivation rec {
-  pname = "check_ssl_cert";
-  version = "2.84.4";
-
-  src = fetchFromGitHub {
-    owner = "matteocorti";
-    repo = "check_ssl_cert";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-HVif2pjVumrf2YFSHbNiL9pfXy8XNeXHRgaIlx/Tzds=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  makeFlags = [
-    "DESTDIR=$(out)/bin"
-    "MANDIR=$(out)/share/man"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/check_ssl_cert \
-      --prefix PATH : "${lib.makeBinPath ([ openssl file which curl bc coreutils bind nmap netcat-gnu python3 ] ++ lib.optional stdenv.hostPlatform.isLinux iproute2) }"
-  '';
-
-  meta = with lib; {
-    description = "Nagios plugin to check the CA and validity of an X.509 certificate";
-    mainProgram = "check_ssl_cert";
-    homepage = "https://github.com/matteocorti/check_ssl_cert";
-    changelog = "https://github.com/matteocorti/check_ssl_cert/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fab ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/monitoring/nagios/plugins/check_systemd.nix b/pkgs/servers/monitoring/nagios/plugins/check_systemd.nix
deleted file mode 100644
index fe1500d53f54..000000000000
--- a/pkgs/servers/monitoring/nagios/plugins/check_systemd.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ fetchFromGitHub, python3Packages, lib }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "check_systemd";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "Josef-Friedrich";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "11sc0gycxzq1vfvin501jnwnky2ky6ns64yjiw8vq9vmkbf8nni6";
-  };
-
-  propagatedBuildInputs = with python3Packages; [ nagiosplugin ];
-
-  postInstall = ''
-    # check_systemd is only a broken stub calling check_systemd.py
-    mv $out/bin/check_systemd{.py,}
-  '';
-
-  # the test scripts run ./check_systemd.py and check_systemd. Patch to
-  # the installed, patchShebanged executable in $out/bin
-  preCheck = ''
-    find test -name "*.py" -execdir sed -i "s@./check_systemd.py@$out/bin/check_systemd@" '{}' ";"
-    export PATH=$PATH:$out/bin
-  '';
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
-
-  meta = with lib; {
-    description = "Nagios / Icinga monitoring plugin to check systemd for failed units";
-    mainProgram = "check_systemd";
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/Josef-Friedrich/check_systemd/releases";
-    maintainers = with maintainers; [ symphorien ];
-    license = licenses.lgpl2Only;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/servers/monitoring/nagios/plugins/smartmon.nix b/pkgs/servers/monitoring/nagios/plugins/smartmon.nix
deleted file mode 100644
index ddf13f97a58c..000000000000
--- a/pkgs/servers/monitoring/nagios/plugins/smartmon.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3
-, smartmontools
-}:
-
-stdenv.mkDerivation rec {
-  pname = "check_smartmon";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner  = "driehuis";
-    repo   = "Nagios_check_smartmon";
-    rev    = version;
-    sha256 = "tiIeFiHdDgqoeznk9XdCE7owIMnnsQ0fmtj8foFoUD8=";
-  };
-
-  buildInputs = [
-    (python3.withPackages (pp: [ pp.psutil ]))
-    smartmontools
-  ];
-
-  postPatch = ''
-    patchShebangs check_smartmon.py
-    substituteInPlace check_smartmon.py \
-      --replace '"/usr/sbin/smartctl"' '"${smartmontools}/bin/smartctl"'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm 755 check_smartmon.py $out/bin/check_smartmon
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Nagios-Plugin that uses smartmontools to check disk health status and temperature";
-    mainProgram = "check_smartmon";
-    homepage = "https://github.com/driehuis/Nagios_check_smartmon";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ mariaa144 ];
-  };
-}
diff --git a/pkgs/servers/monitoring/nagios/plugins/zfs.nix b/pkgs/servers/monitoring/nagios/plugins/zfs.nix
deleted file mode 100644
index 0ec84722d201..000000000000
--- a/pkgs/servers/monitoring/nagios/plugins/zfs.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3
-, zfs
-, sudo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "check_zfs";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "zlacelle";
-    repo = "nagios_check_zfs_linux";
-    rev = version;
-    sha256 = "gPLCNt6hp4E94s9/PRgsnBN5XXQQ+s2MGcgRFeknXg4=";
-  };
-
-  buildInputs = [ python3 zfs sudo ];
-
-  postPatch = ''
-    patchShebangs check_zfs.py
-    substituteInPlace check_zfs.py \
-      --replace "'/usr/bin/sudo'" "'${sudo}/bin/sudo'" \
-      --replace "'/sbin/zpool'" "'${zfs}/bin/zpool'" \
-      --replace "'/sbin/zfs'" "'${zfs}/bin/zfs'"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 755 check_zfs.py $out/bin/check_zfs
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Check the health, capacity, fragmentation, and other things for use with Nagios monitoring";
-    mainProgram = "check_zfs";
-    homepage = "https://github.com/zlacelle/nagios_check_zfs_linux";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ mariaa144 ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/esxi.nix b/pkgs/servers/monitoring/plugins/esxi.nix
deleted file mode 100644
index 85192c0174d1..000000000000
--- a/pkgs/servers/monitoring/plugins/esxi.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages }:
-
-let
-  bName = "check_esxi_hardware";
-
-in python3Packages.buildPythonApplication rec {
-  pname = lib.replaceStrings [ "_" ] [ "-" ] bName;
-  version = "20200710";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner  = "Napsty";
-    repo   = bName;
-    rev    = version;
-    sha256 = "EC6np/01S+5SA2H9z5psJ9Pq/YoEyGdHL9wHUKKsNas=";
-  };
-
-  dontBuild = true;
-  doCheck = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ${bName}.py $out/bin/${bName}
-    install -Dm644 -t $out/share/doc/${pname} README.md
-
-    runHook postInstall
-  '';
-
-  propagatedBuildInputs = with python3Packages; [ pywbem requests setuptools ];
-
-  meta = with lib; {
-    homepage = "https://www.claudiokuenzler.com/nagios-plugins/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/labs_consol_de.nix b/pkgs/servers/monitoring/plugins/labs_consol_de.nix
deleted file mode 100644
index 255fd01f71f2..000000000000
--- a/pkgs/servers/monitoring/plugins/labs_consol_de.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, autoreconfHook, makeWrapper
-, perlPackages, coreutils, gnused, gnugrep }:
-
-let
-  glplugin = fetchFromGitHub {
-    owner = "lausser";
-    repo   = "GLPlugin";
-    rev    = "ef3107f01afe55fad5452e64ac5bbea00b18a8d5";
-    sha256 = "047fwrycsl2vmpi4wl46fs6f8y191d6qc9ms5rvmrj1dm2r828ws";
-  };
-
-  generic = { pname, version, sha256, description, buildInputs, ... }:
-  stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchurl {
-      url = "https://labs.consol.de/assets/downloads/nagios/${pname}-${version}.tar.gz";
-      inherit sha256;
-    };
-
-    buildInputs = [ perlPackages.perl ] ++ buildInputs;
-
-    nativeBuildInputs = [ autoreconfHook makeWrapper ];
-
-    prePatch = ''
-      rm -rf GLPlugin
-      ln -s ${glplugin} GLPlugin
-      substituteInPlace plugins-scripts/Makefile.am \
-        --replace /bin/cat  ${lib.getBin coreutils}/bin/cat \
-        --replace /bin/echo ${lib.getBin coreutils}/bin/echo \
-        --replace /bin/grep ${lib.getBin gnugrep}/bin/grep \
-        --replace /bin/sed  ${lib.getBin gnused}/bin/sed
-    '';
-
-    postInstall = ''
-      test -d $out/libexec && ln -sr $out/libexec $out/bin
-    '';
-
-    postFixup = ''
-      for f in $out/bin/* ; do
-        wrapProgram $f --prefix PERL5LIB : $PERL5LIB
-      done
-    '';
-
-    meta = {
-      homepage    = "https://labs.consol.de/";
-      license     = lib.licenses.gpl2Only;
-      maintainers = with lib.maintainers; [ peterhoeg ];
-      inherit description;
-    };
-  };
-
-in {
-  check-mssql-health = generic {
-    pname       = "check_mssql_health";
-    version     = "2.6.4.15";
-    sha256      = "12z0b3c2p18viy7s93r6bbl8fvgsqh80136d07118qhxshp1pwxg";
-    description = "Check plugin for Microsoft SQL Server";
-    buildInputs = [ perlPackages.DBDsybase ];
-  };
-
-  check-nwc-health = generic {
-    pname       = "check_nwc_health";
-    version     = "7.10.0.6";
-    sha256      = "092rhaqnk3403z0y60x38vgh65gcia3wrd6gp8mr7wszja38kxv2";
-    description = "Check plugin for network equipment";
-    buildInputs = [ perlPackages.NetSNMP ];
-  };
-
-  check-ups-health = generic {
-    pname       = "check_ups_health";
-    version     = "2.8.3.3";
-    sha256      = "0qc2aglppwr9ms4p53kh9nr48625sqrbn46xs0k9rx5sv8hil9hm";
-    description = "Check plugin for UPSs";
-    buildInputs = [ perlPackages.NetSNMP ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/openvpn.nix b/pkgs/servers/monitoring/plugins/openvpn.nix
deleted file mode 100644
index 1bf6584abfdd..000000000000
--- a/pkgs/servers/monitoring/plugins/openvpn.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "check-openvpn";
-  version = "0.0.1";
-
-  src = fetchFromGitHub {
-    owner = "liquidat";
-    repo = "nagios-icinga-openvpn";
-    rev = version;
-    sha256 = "1vz3p7nckc5k5f06nm1xfzpykhyndh2dzyagmifrzg5k478p1lpm";
-  };
-
-  # no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Nagios/icinga/sensu check plugin for OpenVPN";
-    mainProgram = "check_openvpn";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/uptime.nix b/pkgs/servers/monitoring/plugins/uptime.nix
deleted file mode 100644
index 04a3ba18aa79..000000000000
--- a/pkgs/servers/monitoring/plugins/uptime.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
-
-stdenv.mkDerivation {
-  pname = "check-uptime";
-  version = "20161112";
-
-  src = fetchFromGitHub {
-    owner  = "madrisan";
-    repo   = "nagios-plugins-uptime";
-    rev    = "51822dacd1d404b3eabf3b4984c64b2475ed6f3b";
-    sha256 = "18q9ibzqn97dsyr9xs3w9mqk80nmmfw3kcjidrdsj542amlsycyk";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  enableParallelBuilding = true;
-
-  postInstall = "ln -sr $out/libexec $out/bin";
-
-  meta = with lib; {
-    description = "Uptime check plugin for Sensu/Nagios/others";
-    homepage    = "https://github.com/madrisan/nagios-plugins-uptime";
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/wmiplus/default.nix b/pkgs/servers/monitoring/plugins/wmiplus/default.nix
deleted file mode 100644
index 5ad284da002c..000000000000
--- a/pkgs/servers/monitoring/plugins/wmiplus/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages, txt2man
-, monitoring-plugins
-, wmic-bin ? null }:
-
-stdenv.mkDerivation rec {
-  pname = "check-wmiplus";
-  version = "1.65";
-
-  # We fetch from github.com instead of the proper upstream as nix-build errors
-  # out with 406 when trying to fetch the sources
-  src = fetchFromGitHub {
-    owner = "speartail";
-    repo = "checkwmiplus";
-    rev = "v${version}";
-    sha256 = "1as0iyhy4flpm37mb7lvah7rnd6ax88appjm1icwhy7iq03wi8pl";
-  };
-
-  patches = [
-    ./wmiplus_fix_manpage.patch
-  ];
-
-  propagatedBuildInputs = with perlPackages; [
-    BHooksEndOfScope ClassDataInheritable ClassInspector ClassSingleton
-    ConfigIniFiles DateTime DateTimeLocale DateTimeTimeZone DevelStackTrace
-    EvalClosure ExceptionClass FileShareDir ModuleImplementation ModuleRuntime
-    MROCompat namespaceautoclean namespaceclean NumberFormat PackageStash
-    ParamsValidate ParamsValidationCompiler RoleTiny Specio
-    SubExporterProgressive SubIdentify TryTiny
-  ];
-
-  nativeBuildInputs = [ makeWrapper txt2man ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false; # no checks
-
-  postPatch = ''
-    substituteInPlace check_wmi_plus.pl \
-      --replace /usr/bin/wmic                      ${wmic-bin}/bin/wmic \
-      --replace /etc/check_wmi_plus                $out/etc/check_wmi_plus \
-      --replace /opt/nagios/bin/plugins            $out/etc/check_wmi_plus \
-      --replace /usr/lib/nagios/plugins            ${monitoring-plugins}/libexec \
-      --replace '$base_dir/check_wmi_plus_help.pl' "$out/bin/check_wmi_plus_help.pl"
-
-    for f in *.pl ; do
-      substituteInPlace $f --replace /usr/bin/perl ${perlPackages.perl}/bin/perl
-    done
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin *.pl
-    install -Dm644 -t $out/share/doc/${pname} *.txt
-    cp -r etc $out/
-
-    runHook postInstall
-  '';
-
-  # 1. we need to wait until the main binary has been fixed up with proper perl paths before we can run it to generate the man page
-  # 2. txt2man returns exit code 3 even if it works, so we add the || true bit
-  postFixup = ''
-    wrapProgram $out/bin/check_wmi_plus.pl \
-      --set PERL5LIB "${perlPackages.makePerlPath propagatedBuildInputs}"
-
-    mkdir -p $out/share/man/man1
-    $out/bin/check_wmi_plus.pl --help | txt2man -d 1970-01-01 -s 1 -t check_wmi_plus -r "Check WMI Plus ${version}" > $out/share/man/man1/check_wmi_plus.1 || true
-    gzip $out/share/man/man1/check_wmi_plus.1
-  '';
-
-  meta = with lib; {
-    description = "Sensu/nagios plugin using WMI to query Windows hosts";
-    homepage = "http://edcint.co.nz/checkwmiplus";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/servers/monitoring/plugins/wmiplus/wmiplus_fix_manpage.patch b/pkgs/servers/monitoring/plugins/wmiplus/wmiplus_fix_manpage.patch
deleted file mode 100644
index 16e81d1014d2..000000000000
--- a/pkgs/servers/monitoring/plugins/wmiplus/wmiplus_fix_manpage.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/check_wmi_plus.makeman.sh b/check_wmi_plus.makeman.sh
-index 38dc7a4..3fe4369 100755
---- a/check_wmi_plus.makeman.sh
-+++ b/check_wmi_plus.makeman.sh
-@@ -19,15 +19,6 @@ mkdir -p "$manpage_dir/man1"
- # the full path to the manpage file
- manfile="$manpage_dir/man1/check_wmi_plus.1"
- 
--# if we are not running in a terminal then only show the text-based help
--if [ ! -t 0 ]; then
--   # we are not running in a terminal
--   echo "Not running in a terminal - showing text-based help"
--   echo
--   exec $check_wmi_plus_text_help
--fi
--
--
- usage()
- {
- cat << EOT
-diff --git a/check_wmi_plus_help.pl b/check_wmi_plus_help.pl
-index 3440db2..2982da2 100755
---- a/check_wmi_plus_help.pl
-+++ b/check_wmi_plus_help.pl
-@@ -24,7 +24,7 @@ if ($opt_help) {
-       # we have the script to make the manpage and have not been asked to show text only help
-       exec ("$make_manpage_script \"$0 --itexthelp\" \"$manpage_dir\"") or print STDERR "couldn't exec $make_manpage_script: $!";
-    } else {
--      print "Warning: Can not access/execute Manpage script ($make_manpage_script).\nShowing help in text-only format.\n\n";
-+     # print "Warning: Can not access/execute Manpage script ($make_manpage_script).\nShowing help in text-only format.\n\n";
-    }
- }
- 
-@@ -692,4 +692,4 @@ show_ini_help_overview(1);
- finish_program($ERRORS{'UNKNOWN'});
- }
- 
--1;
-\ No newline at end of file
-+1;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 972743705c9f..2f54642e3632 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -231,6 +231,17 @@ mapAliases {
   ccloud-cli = throw "ccloud-cli has been removed, please use confluent-cli instead"; # Added 2023-06-09
   certmgr-selfsigned = certmgr; # Added 2023-11-30
   challenger = taler-challenger; # Added 2024-09-04
+  check_smartmon = throw "'check_smartmon' has been renamed to 'nagiosPlugins.check_smartmon'"; # Added 2024-05-03
+  check_systemd = throw "'check_systemd' has been renamed to 'nagiosPlugins.check_systemd'"; # Added 2024-05-03
+  check_zfs = throw "'check_zfs' has been renamed to 'nagiosPlugins.check_zfs'"; # Added 2024-05-03
+  check-esxi-hardware = throw "'check-esxi-hardware' has been renamed to 'nagiosPlugins.check_esxi_hardware'"; # Added 2024-05-03
+  check-mssql-health = throw "'check-mssql-health' has been renamed to 'nagiosPlugins.check_mssql_health'"; # Added 2024-05-03
+  check-nwc-health = throw "'check-nwc-health' has been renamed to 'nagiosPlugins.check_nwc_health'"; # Added 2024-05-03
+  check-openvpn = throw "'check-openvpn' has been renamed to 'nagiosPlugins.check_openvpn'"; # Added 2024-05-03
+  check-ups-health = throw "'check-ups-health' has been renamed to 'nagiosPlugins.check_ups_health'"; # Added 2024-05-03
+  check-uptime = throw "'check-uptime' has been renamed to 'nagiosPlugins.check_uptime'"; # Added 2024-05-03
+  check-wmiplus = throw "'check-wmiplus' has been renamed to 'nagiosPlugins.check_wmi_plus'"; # Added 2024-05-03
+  checkSSLCert = throw "'checkSSLCert' has been renamed to 'nagiosPlugins.check_ssl_cert'"; # Added 2024-05-03
   chefdk = throw "chefdk has been removed due to being deprecated upstream by Chef Workstation"; # Added 2023-03-22
   chia = throw "chia has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # Added 2023-11-30
   chia-dev-tools = throw "chia-dev-tools has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # Added 2023-11-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8630eb31bed5..ee60ffcc5ec1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24965,29 +24965,14 @@ with pkgs;
 
   nagios = callPackage ../servers/monitoring/nagios { };
 
-  monitoring-plugins = callPackage ../servers/monitoring/plugins { };
-
-  inherit (callPackage ../servers/monitoring/plugins/labs_consol_de.nix { })
-    check-mssql-health
-    check-nwc-health
-    check-ups-health;
-
-  check-openvpn = callPackage ../servers/monitoring/plugins/openvpn.nix { };
-
-  check_smartmon = callPackage ../servers/monitoring/nagios/plugins/smartmon.nix { };
-
-  checkSSLCert = callPackage ../servers/monitoring/nagios/plugins/check_ssl_cert.nix { };
+  nagiosPlugins = callPackages ../servers/monitoring/nagios-plugins { };
 
-  check_systemd = callPackage ../servers/monitoring/nagios/plugins/check_systemd.nix { };
-
-  check_zfs = callPackage ../servers/monitoring/nagios/plugins/zfs.nix { };
+  monitoring-plugins = callPackage ../servers/monitoring/plugins { };
 
   neo4j = callPackage ../servers/nosql/neo4j { };
 
   neo4j-desktop = callPackage ../applications/misc/neo4j-desktop { };
 
-  check-esxi-hardware = callPackage ../servers/monitoring/plugins/esxi.nix { };
-
   net-snmp = callPackage ../servers/monitoring/net-snmp { };
 
   newrelic-sysmond = callPackage ../servers/monitoring/newrelic-sysmond { };
@@ -25278,8 +25263,6 @@ with pkgs;
     sensu-go-backend
     sensu-go-cli;
 
-  check-wmiplus = callPackage ../servers/monitoring/plugins/wmiplus { };
-
   shishi = callPackage ../servers/shishi {
       pam = if stdenv.hostPlatform.isLinux then pam else null;
       # see also openssl, which has/had this same trick
@@ -38627,8 +38610,6 @@ with pkgs;
 
   wmic-bin = callPackage ../servers/monitoring/plugins/wmic-bin.nix { };
 
-  check-uptime = callPackage ../servers/monitoring/plugins/uptime.nix { };
-
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { };
 
   vdr = callPackage ../applications/video/vdr { };
