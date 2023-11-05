From: "Brian Choy" <bycEEE@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmpwn:init at 0.97b
Date: Sun, 05 Nov 2023 10:23:43 +0000
Message-ID: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
In-Reply-To: <265630@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630/commits/0ef6016533424a8ad85b86693aa0af1a95f0d7c7
X-GitHub-Login: bycEEE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snmpwn/Gemfile      |  8 +++
 pkgs/by-name/sn/snmpwn/Gemfile.lock | 29 +++++++++
 pkgs/by-name/sn/snmpwn/gemset.nix   | 95 +++++++++++++++++++++++++++++
 pkgs/by-name/sn/snmpwn/package.nix  | 45 ++++++++++++++
 4 files changed, 177 insertions(+)
 create mode 100644 pkgs/by-name/sn/snmpwn/Gemfile
 create mode 100644 pkgs/by-name/sn/snmpwn/Gemfile.lock
 create mode 100644 pkgs/by-name/sn/snmpwn/gemset.nix
 create mode 100644 pkgs/by-name/sn/snmpwn/package.nix

diff --git a/pkgs/by-name/sn/snmpwn/Gemfile b/pkgs/by-name/sn/snmpwn/Gemfile
new file mode 100644
index 000000000000..a72f9cd917f5
--- /dev/null
+++ b/pkgs/by-name/sn/snmpwn/Gemfile
@@ -0,0 +1,8 @@
+source "https://rubygems.org"
+
+gem 'tty-command'
+gem 'tty-spinner'
+gem 'optimist'
+gem 'colorize'
+gem 'logger'
+gem 'text-table'
diff --git a/pkgs/by-name/sn/snmpwn/Gemfile.lock b/pkgs/by-name/sn/snmpwn/Gemfile.lock
new file mode 100644
index 000000000000..7d22d802210e
--- /dev/null
+++ b/pkgs/by-name/sn/snmpwn/Gemfile.lock
@@ -0,0 +1,29 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    colorize (1.1.0)
+    logger (1.5.3)
+    optimist (3.1.0)
+    pastel (0.8.0)
+      tty-color (~> 0.5)
+    text-table (1.2.4)
+    tty-color (0.6.0)
+    tty-command (0.10.1)
+      pastel (~> 0.8)
+    tty-cursor (0.7.1)
+    tty-spinner (0.9.3)
+      tty-cursor (~> 0.7)
+
+PLATFORMS
+  x86_64-linux
+
+DEPENDENCIES
+  colorize
+  logger
+  optimist
+  text-table
+  tty-command
+  tty-spinner
+
+BUNDLED WITH
+   2.4.21
diff --git a/pkgs/by-name/sn/snmpwn/gemset.nix b/pkgs/by-name/sn/snmpwn/gemset.nix
new file mode 100644
index 000000000000..4fbe1a82891b
--- /dev/null
+++ b/pkgs/by-name/sn/snmpwn/gemset.nix
@@ -0,0 +1,95 @@
+{
+  colorize = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dy8ryhcdzgmbvj7jpa1qq3bhhk1m7a2pz6ip0m6dxh30rzj7d9h";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yyn64c92wx8c37dqh1b080rqc80idq56g2plfqls9f9q8l32i7d";
+      type = "gem";
+    };
+    version = "1.5.3";
+  };
+  optimist = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0q4jqq3v1bxlfr9jgqmahnygkvl81lr6s1rhm8qg66c9xr9nz241";
+      type = "gem";
+    };
+    version = "3.1.0";
+  };
+  pastel = {
+    dependencies = [ "tty-color" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  text-table = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06yhlnb49fn0fhkmi6lrziyv2hd42gcm2zi3sggm2qab48qxn94j";
+      type = "gem";
+    };
+    version = "1.2.4";
+  };
+  tty-color = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0aik4kmhwwrmkysha7qibi2nyzb4c8kp42bd5vxnf8sf7b53g73g";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  tty-command = {
+    dependencies = [ "pastel" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14hi8xiahfrrnydw6g3i30lxvvz90wp4xsrlhx8mabckrcglfv0c";
+      type = "gem";
+    };
+    version = "0.10.1";
+  };
+  tty-cursor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j5zw041jgkmn605ya1zc151bxgxl6v192v2i26qhxx7ws2l2lvr";
+      type = "gem";
+    };
+    version = "0.7.1";
+  };
+  tty-spinner = {
+    dependencies = [ "tty-cursor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0hh5awmijnzw9flmh5ak610x1d00xiqagxa5mbr63ysggc26y0qf";
+      type = "gem";
+    };
+    version = "0.9.3";
+  };
+}
diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix
new file mode 100644
index 000000000000..bc369442f25f
--- /dev/null
+++ b/pkgs/by-name/sn/snmpwn/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  net-snmp,
+  bundlerEnv,
+  fetchFromGitHub,
+}: let
+  rubyEnv = bundlerEnv {
+    name = "snmpwn-ruby-env";
+    gemdir = ./.;
+  };
+in
+  stdenv.mkDerivation rec {
+    pname = "snmpwn";
+    version = "0.97b";
+    src = fetchFromGitHub {
+      owner = "hatlord";
+      repo = "snmpwn";
+      rev = "0dee1d02e1d24159664ad56533a081f0039a68bf";
+      hash = "sha256-qLv6bS+U3PojNesABf2vgU3USEzfiymTz8pEYSIufkQ=";
+    };
+
+    buildInputs = [rubyEnv.wrappedRuby];
+
+    postPatch = ''
+      substituteInPlace ./snmpwn.rb --replace 'cmd.run!("snmpwalk' 'cmd.run!("${lib.getExe' net-snmp "snmpwalk"}'
+    '';
+
+    installPhase = ''
+      runHook preBuild
+      mkdir -p $out/bin
+      cp *.rb $out/bin
+      mv $out/bin/snmpwn.rb $out/bin/snmpwn
+      runHook postBuild
+    '';
+
+    meta = with lib; {
+      description = "SNMPv3 user enumerator and attack tool";
+      homepage = "https://github.com/hatlord/snmpwn";
+      license = licenses.mit;
+      maintainers = with maintainers; [bycEEE];
+      platforms = platforms.linux;
+      mainProgram = "snmpwn";
+    };
+  }
