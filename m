From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] autorecon: init at 0-unstable-2024-06-11
Date: Tue, 16 Jul 2024 05:08:19 +0000
Message-ID: <327560.patch.495d098fdf2c@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/495d098fdf2c06b7277b4b43abbf3ba4d01ab5e8
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/autorecon/dont-copy-perms.patch        |  50 +++++++
 pkgs/by-name/au/autorecon/package.nix         | 122 ++++++++++++++++++
 2 files changed, 172 insertions(+)
 create mode 100644 pkgs/by-name/au/autorecon/dont-copy-perms.patch
 create mode 100644 pkgs/by-name/au/autorecon/package.nix

diff --git a/pkgs/by-name/au/autorecon/dont-copy-perms.patch b/pkgs/by-name/au/autorecon/dont-copy-perms.patch
new file mode 100644
index 000000000000..04ab890afbf3
--- /dev/null
+++ b/pkgs/by-name/au/autorecon/dont-copy-perms.patch
@@ -0,0 +1,50 @@
+diff --git a/autorecon/main.py b/autorecon/main.py
+index 655739d..e2d9414 100644
+--- a/autorecon/main.py
++++ b/autorecon/main.py
+@@ -23,28 +23,37 @@ if not os.path.exists(config['config_dir']):
+ 	shutil.rmtree(config['config_dir'], ignore_errors=True, onerror=None)
+ 	os.makedirs(config['config_dir'], exist_ok=True)
+ 	open(os.path.join(config['config_dir'], 'VERSION-' + VERSION), 'a').close()
+-	shutil.copy(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'config.toml'), os.path.join(config['config_dir'], 'config.toml'))
+-	shutil.copy(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'global.toml'), os.path.join(config['config_dir'], 'global.toml'))
++	shutil.copyfile(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'config.toml'), os.path.join(config['config_dir'], 'config.toml'))
++	shutil.copyfile(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'global.toml'), os.path.join(config['config_dir'], 'global.toml'))
+ else:
+ 	if not os.path.exists(os.path.join(config['config_dir'], 'config.toml')):
+-		shutil.copy(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'config.toml'), os.path.join(config['config_dir'], 'config.toml'))
++		shutil.copyfile(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'config.toml'), os.path.join(config['config_dir'], 'config.toml'))
+ 	if not os.path.exists(os.path.join(config['config_dir'], 'global.toml')):
+-		shutil.copy(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'global.toml'), os.path.join(config['config_dir'], 'global.toml'))
++		shutil.copyfile(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'global.toml'), os.path.join(config['config_dir'], 'global.toml'))
+ 	if not os.path.exists(os.path.join(config['config_dir'], 'VERSION-' + VERSION)):
+ 		warn('It looks like the config in ' + config['config_dir'] + ' is outdated. Please remove the ' + config['config_dir'] + ' directory and re-run AutoRecon to rebuild it.')
+ 
++def copy_contents(src, dst):
++	os.makedirs(dst, exist_ok=True)
++	with os.scandir(src) as itr:
++		entries = list(itr)
++	for srcentry in entries:
++		srcname = os.path.join(src, srcentry.name)
++		dstname = os.path.join(dst, srcentry.name)
++		if os.path.isfile(srcname):
++			shutil.copyfile(srcname, dstname)
+ 
+ if not os.path.exists(config['data_dir']):
+ 	shutil.rmtree(config['data_dir'], ignore_errors=True, onerror=None)
+ 	os.makedirs(config['data_dir'], exist_ok=True)
+ 	open(os.path.join(config['data_dir'], 'VERSION-' + VERSION), 'a').close()
+-	shutil.copytree(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'default-plugins'), os.path.join(config['data_dir'], 'plugins'))
+-	shutil.copytree(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'wordlists'), os.path.join(config['data_dir'], 'wordlists'))
++	copy_contents(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'default-plugins'), os.path.join(config['data_dir'], 'plugins'))
++	copy_contents(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'wordlists'), os.path.join(config['data_dir'], 'wordlists'))
+ else:
+ 	if not os.path.exists(os.path.join(config['data_dir'], 'plugins')):
+-		shutil.copytree(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'default-plugins'), os.path.join(config['data_dir'], 'plugins'))
++		copy_contents(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'default-plugins'), os.path.join(config['data_dir'], 'plugins'))
+ 	if not os.path.exists(os.path.join(config['data_dir'], 'wordlists')):
+-		shutil.copytree(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'wordlists'), os.path.join(config['data_dir'], 'wordlists'))
++		copy_contents(os.path.join(os.path.dirname(os.path.realpath(__file__)), 'wordlists'), os.path.join(config['data_dir'], 'wordlists'))
+ 	if not os.path.exists(os.path.join(config['data_dir'], 'VERSION-' + VERSION)):
+ 		warn('It looks like the plugins in ' + config['data_dir'] + ' are outdated. Please remove the ' + config['data_dir'] + ' directory and re-run AutoRecon to rebuild them.')
+ 
diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
new file mode 100644
index 000000000000..ac65889519fd
--- /dev/null
+++ b/pkgs/by-name/au/autorecon/package.nix
@@ -0,0 +1,122 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, python3
+, seclists
+, curl
+, dnsrecon
+, enum4linux
+, feroxbuster
+, gobuster
+, impacket-scripts
+, nbtscan
+, nikto
+, nmap
+, onesixtyone
+, oscanner
+, valkey
+, samba
+, smbmap
+, net-snmp
+, sslscan
+, tnscmd10g
+, whatweb
+, dirsearch
+, ffuf
+, dirb
+, dig
+, rsync
+, nfs-utils
+, thc-hydra
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "autorecon";
+  version = "0-unstable-2024-06-11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Tib3rius";
+    repo = "AutoRecon";
+    rev = "19cc46b4c8d526a345412ef064e19f6e67965e40";
+    hash = "sha256-7Yi0WOfv/I6aFFZKrQjK8cyZNdpyx/ifcGiYVWh1WeU=";
+  };
+
+  patches = [
+    (fetchurl {
+      name = "fix-invalid-escape-sequence-errors.patch";
+      url = "https://gitlab.com/kalilinux/packages/autorecon/-/raw/00b26cb4c663dbec7668bd90677f48ad194ab28f/debian/patches/fix-invalid-escape-sequence-errors.patch";
+      hash = "sha256-Kp943Ks0/jXiXvjPZSzsibS2dZgUOeNHLmOZn54dBEo=";
+    })
+    # Don't copy read-only file permissions when creating default config/data
+    ./dont-copy-perms.patch
+  ];
+
+  postPatch = ''
+    # Replace hardcoded seclists path
+    find . -type f -exec sed -i 's|/usr/share/seclists/|${seclists}/share/wordlists/seclists/|g' {} +
+
+    # wkhtmltopdf marked as insecure in nixpkgs
+    rm autorecon/default-plugins/wkhtmltoimage.py
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    appdirs
+    colorama
+    impacket
+    psutil
+    requests
+    toml
+    unidecode
+  ];
+
+  pythonRelaxDeps = true;
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath ([
+      # Runtime dependencies listed in README.md
+      curl
+      dnsrecon
+      enum4linux
+      feroxbuster
+      gobuster
+      impacket-scripts
+      nbtscan
+      nikto
+      nmap
+      onesixtyone
+      oscanner
+      valkey
+      samba
+      smbmap
+      net-snmp
+      sslscan
+      # sipvicious is always a manual command
+      tnscmd10g
+      whatweb
+      # wkhtmltopdf marked as insecure
+
+      # Runtime dependencies not listed in README.md
+      dirsearch
+      ffuf
+      dirb
+      dig
+      rsync
+      thc-hydra
+    ] ++ lib.optionals stdenv.hostPlatform.isLinux [ nfs-utils ])}"
+  ];
+
+  meta = {
+    description = "Network reconnaissance tool which performs automated enumeration of services";
+    homepage = "https://github.com/Tib3rius/AutoRecon";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "autorecon";
+    maintainers = with lib.maintainers; [ emilytrau ];
+  };
+}
