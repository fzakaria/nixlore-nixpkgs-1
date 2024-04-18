From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] grist-core: init at 1.1.13
Date: Thu, 18 Apr 2024 09:21:30 +0000
Message-ID: <305019.patch.2b71f819eca4@nixpkgs.nixlore.dev>
In-Reply-To: <305019@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019/commits/2b71f819eca4b07ed4644b1354eecfd8f031f968
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gr/grist-core/gvisor_run_py.patch | 111 +++++++++++++++
 pkgs/by-name/gr/grist-core/package.nix        | 133 ++++++++++++++++++
 2 files changed, 244 insertions(+)
 create mode 100644 pkgs/by-name/gr/grist-core/gvisor_run_py.patch
 create mode 100644 pkgs/by-name/gr/grist-core/package.nix

diff --git a/pkgs/by-name/gr/grist-core/gvisor_run_py.patch b/pkgs/by-name/gr/grist-core/gvisor_run_py.patch
new file mode 100644
index 000000000000..92c7cde9bb9e
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/gvisor_run_py.patch
@@ -0,0 +1,111 @@
+diff --git a/sandbox/gvisor/run.py b/sandbox/gvisor/run.py
+index 61a6b916..47eee21e 100755
+--- a/sandbox/gvisor/run.py
++++ b/sandbox/gvisor/run.py
+@@ -48,8 +48,7 @@ sys.stderr.write('run.py: ' + ' '.join(sys.argv) + "\n")
+ sys.stderr.flush()
+ 
+ include_bash = args.command == 'bash'
+-include_python2 = args.command == 'python2'
+-include_python3 = args.command == 'python3'
++include_python3 = args.command == 'python3' or args.command == 'python2'
+ 
+ # Basic settings for gvisor's runsc.  This follows the standard OCI specification:
+ #   https://github.com/opencontainers/runtime-spec/blob/master/config.md
+@@ -72,11 +71,9 @@ mounts = [             # These will be filled in more fully programmatically bel
+     ]
+   }
+ ]
++path = "PATH=/usr/bin:/bin"
+ preserved = set()
+-env = [
+-  "PATH=/usr/local/bin:/usr/bin:/bin",
+-  "LD_LIBRARY_PATH=/usr/local/lib"      # Assumes python version in /usr/local
+-] + (args.env or [])
++env = (args.env or [])
+ settings = {
+   "ociVersion": "1.0.0",
+   "process": {
+@@ -158,41 +155,17 @@ exceptions += ["proc", "sys"]   # already virtualized
+ start = args.start
+ if include_bash or start:
+   exceptions.append("bin")
+-  preserve("/usr/bin")
++  preserve("@bash@/bin/sh")
++  path += ":@bash@/bin"
++
+ 
+-preserve("/usr/local/lib")
+ if os.path.exists('/lib64'):
+   preserve("/lib64")
+ if os.path.exists('/usr/lib64'):
+   preserve("/usr/lib64")
+-preserve("/usr/lib")
+-
+-# include python3 for bash and python3
+-best = None
+-if not include_python2:
+-  # We expect python3 in /usr/bin or /usr/local/bin.
+-  candidates = [
+-    path
+-    # Pick the most generic python if not matching python3.11.
+-    # Sorry this is delicate because of restores, mounts, symlinks.
+-    for pattern in ['python3.11', 'python3.10', 'python3.9', 'python3', 'python3*']
+-    for root in ['/usr/local', '/usr']
+-    for path in glob.glob(f'{root}/bin/{pattern}')
+-    if os.path.exists(path)
+-  ]
+-  if not candidates:
+-    raise Exception('could not find python3')
+-  best = os.path.realpath(candidates[0])
+-  preserve(best)
+ 
+-# include python2 for bash and python2
+-if not include_python3:
+-  # Try to include python2 only if it is present or we were specifically asked for it.
+-  # This is to facilitate testing on a python3-only container.
+-  if os.path.exists("/usr/bin/python2.7") or include_python2:
+-    preserve("/usr/bin/python2.7", short_failure=True)
+-    best = "/usr/bin/python2.7"
+-  preserve("/usr/lib")
++preserve("@python3@/bin/python")
++path += ":@python3@/bin"
+ 
+ # Set up any specific shares requested.
+ if args.mount:
+@@ -211,28 +184,30 @@ for directory in os.listdir('/'):
+ # because gvisor is written in Go and doesn't use the standard library that faketime
+ # tweaks.
+ if args.faketime:
+-  preserve('/usr/lib/x86_64-linux-gnu/faketime')
++  preserve("@libfaketime@/bin/faketime")
++  preserve("@coreutils@/bin/date")
++  path += ":@libfaketime@/bin:@coreutils@/bin"
+   cmd_args.append('faketime')
+   cmd_args.append('-f')
+   cmd_args.append('2020-01-01 00:00:00' if args.faketime == 'default' else args.faketime)
+-  preserve('/usr/bin/faketime')
+-  preserve('/bin/date')
+ 
+ # Pick and set an initial entry point (bash or python).
+ if start:
+   cmd_args.append(start)
+ else:
+-  cmd_args.append('bash' if include_bash else best)
++    cmd_args.append('bash' if include_bash else "@python3@/bin/python")
+ 
+ # Add any requested arguments for the program that will be run.
+ cmd_args += more_args
+ 
++settings["process"]["env"] += path
++
+ # Helper for assembling a runsc command.
+ # Takes the directory to work in and a list of arguments to append.
+ def make_command(root_dir, action):
+   flag_string = os.environ.get('GVISOR_FLAGS') or '-rootless'
+   flags = flag_string.split(' ')
+-  command = ["runsc",
++  command = ["@gvisor@/bin/runsc",
+              "-root", "/tmp/runsc",   # Place container information somewhere writable.
+             ] + flags + [
+              "-network",
diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
new file mode 100644
index 000000000000..e2617faf4b37
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -0,0 +1,133 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, fetchYarnDeps
+, yarn
+, nodejs
+, prefetch-yarn-deps
+, fixup-yarn-lock
+, nodePackages
+, substituteAll
+, bash
+, coreutils
+, libfaketime
+, gvisor
+}:
+
+stdenv.mkDerivation rec {
+  pname = "grist-core";
+  version = "1.1.13";
+
+  src = fetchFromGitHub {
+    owner = "gristlabs";
+    repo = "grist-core";
+    rev = "v${version}";
+    hash = "sha256-lLXgTVhztFGnfrMxks05T8dfE6CH4p/0j8lPieBRGTY=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-cbkykydPfIrlCxaLfdIFseBuNVUtIqPpLR2J3LTFQl4=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./gvisor_run_py.patch;
+      bash = bash;
+      coreutils = coreutils;
+      libfaketime = libfaketime;
+      python3 = passthru.pythonEnv;
+      gvisor = gvisor;
+    })
+  ];
+
+  nativeBuildInputs = with nodePackages; [
+    yarn
+    nodejs
+    prefetch-yarn-deps
+    fixup-yarn-lock
+    node-gyp-build
+    node-pre-gyp
+  ];
+
+  propagatedBuildInputs = with python3.pkgs;
+    [
+      astroid
+      asttokens
+      chardet
+      et-xmlfile
+      executing
+      friendly-traceback
+      iso8601
+      lazy-object-proxy
+      openpyxl
+      phonenumbers
+      pure-eval
+      python-dateutil
+      roman
+      six
+      sortedcontainers
+      stack-data
+      typing-extensions
+      unittest-xml-reporting
+      wrapt
+    ];
+
+  passthru.pythonEnv = python3.withPackages (_: propagatedBuildInputs);
+
+  postPatch = ''
+    rm .yarnrc
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror ${offlineCache}
+    fixup-yarn-lock yarn.lock
+
+    mkdir -p "$HOME/.node-gyp/${nodejs.version}"
+    echo 9 >"$HOME/.node-gyp/${nodejs.version}/installVersion"
+    ln -sfv "${nodejs}/include" "$HOME/.node-gyp/${nodejs.version}"
+    export npm_config_nodedir=${nodejs}
+
+    yarn --offline --frozen-lockfile --ignore-platform --ignore-engines --no-progress --non-interactive install
+    patchShebangs node_modules
+    patchShebangs buildtools
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline run build:prod
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+
+    cp -r _build $out
+    cp -r node_modules $out
+    cp -r plugins $out
+    cp -r sandbox $out
+    cp -r static $out
+    cp -r bower_components $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Grist is the evolution of spreadsheets";
+    homepage = "https://github.com/gristlabs/grist-core";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "grist-core";
+    platforms = lib.platforms.all;
+  };
+}
