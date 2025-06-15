From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.nipap: init nipap test
Date: Sun, 15 Jun 2025 22:30:09 +0000
Message-ID: <417076.patch.9f7948fbecd6@nixpkgs.nixlore.dev>
In-Reply-To: <417076@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076/commits/9f7948fbecd670768e1372773a301d21916c6bb0
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/web-apps/nipap.nix        | 69 +++++++++++++++++++++++++++
 pkgs/by-name/ni/nipap-cli/package.nix |  3 ++
 pkgs/by-name/ni/nipap-www/package.nix |  2 +
 4 files changed, 75 insertions(+)
 create mode 100644 nixos/tests/web-apps/nipap.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 60d118cba38f..7ef46a25e9cb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -938,6 +938,7 @@ in
   nginx-unix-socket = runTest ./nginx-unix-socket.nix;
   nginx-variants = import ./nginx-variants.nix { inherit pkgs runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
+  nipap = runTest ./web-apps/nipap.nix;
   nitter = runTest ./nitter.nix;
   nix-config = runTest ./nix-config.nix;
   nix-ld = runTest ./nix-ld.nix;
diff --git a/nixos/tests/web-apps/nipap.nix b/nixos/tests/web-apps/nipap.nix
new file mode 100644
index 000000000000..bb6f77a1e9d1
--- /dev/null
+++ b/nixos/tests/web-apps/nipap.nix
@@ -0,0 +1,69 @@
+{ pkgs, lib, ... }:
+
+let
+  nipapRc = pkgs.writeText "nipaprc" ''
+    [global]
+    hostname = [::1]
+    port = 1337
+    username = nixostest
+    password = nIx0st3st
+    default_vrf_rt = -
+    default_list_vrf_rt = all
+  '';
+in
+{
+  name = "lukegb";
+  meta.maintainers = [ lib.maintainers.lukegb ];
+
+  nodes.main =
+    { ... }:
+    {
+      services.nipap = {
+        enable = true;
+      };
+
+      environment.systemPackages = [
+        pkgs.nipap-cli
+      ];
+    };
+
+  testScript = ''
+    main.wait_for_unit("nipapd.service")
+    main.wait_for_unit("nipap-www.service")
+
+    # Make sure the web UI is up.
+    main.wait_for_open_port(21337)
+    main.succeed("curl -fvvv -Ls http://localhost:21337/ | grep 'NIPAP'")
+
+    # Check that none of the files we created in /var/lib/nipap are readable.
+    out = main.succeed("ls -l /var/lib/nipap")
+    bad_perms = False
+    for ln in out.split("\n"):
+        ln = ln.strip()
+        if not ln or ln.startswith('total '):
+            continue
+        if not ln.startswith('-rw------- '):
+            print(f"Bad file permissions: {ln}")
+            bad_perms = True
+    if bad_perms:
+        t.fail("One or more files were overly permissive.")
+
+    # Check we created a web-frontend user.
+    main.succeed("nipap-passwd list | grep nipap-www")
+
+    # Create a test user
+    main.succeed("nipap-passwd add -u nixostest -p nIx0st3st -n 'NixOS Test User'")
+
+    # Try to log in with it on the web frontend
+    main.succeed("curl -fvvv -Ls -b \"\" -d username=nixostest -d password=nIx0st3st http://localhost:21337/auth/login | grep 'PrefixListController'")
+
+    # Try to log in with it using the CLI
+    main.copy_from_host("${nipapRc}", "/root/.nipaprc")
+    main.succeed("chmod u=rw,go= /root/.nipaprc")
+    main.succeed("nipap address add prefix 192.0.2.0/24 type assignment description RFC1166")
+    main.succeed("nipap address add prefix 192.0.2.1/32 type host description 'test host'")
+    main.succeed("nipap address add prefix 2001:db8::/32 type reservation description RFC3849")
+    main.succeed("nipap address add prefix 2001:db8:f00f::/48 type assignment description 'eye pee vee six'")
+    main.succeed("nipap address add prefix 2001:db8:f00f:face:dead:beef:cafe:feed/128 type host description 'test host 2'")
+  '';
+}
diff --git a/pkgs/by-name/ni/nipap-cli/package.nix b/pkgs/by-name/ni/nipap-cli/package.nix
index 4568bfe13755..aeb9f33236bf 100644
--- a/pkgs/by-name/ni/nipap-cli/package.nix
+++ b/pkgs/by-name/ni/nipap-cli/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   python312Packages,
+  nixosTests,
 }:
 
 let
@@ -35,6 +36,8 @@ python3Packages.buildPythonApplication rec {
     "nipap_cli.nipap_cli"
   ];
 
+  passthru.tests.nixos = nixosTests.nipap;
+
   meta = {
     description = "Neat IP Address Planner CLI";
     longDescription = ''
diff --git a/pkgs/by-name/ni/nipap-www/package.nix b/pkgs/by-name/ni/nipap-www/package.nix
index 33355ce94a28..420c7a913da8 100644
--- a/pkgs/by-name/ni/nipap-www/package.nix
+++ b/pkgs/by-name/ni/nipap-www/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   python3Packages,
+  nixosTests,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -32,6 +33,7 @@ python3Packages.buildPythonApplication rec {
   passthru = {
     inherit (python3Packages) gunicorn python;
     pythonPath = python3Packages.makePythonPath dependencies;
+    tests.nixos = nixosTests.nipap;
   };
 
   meta = {
