From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixosTests.sourcehut: split tests belonging to different services
Date: Fri, 01 Dec 2023 00:16:25 +0000
Message-ID: <271324.patch.195cbfc0124e@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324/commits/195cbfc0124ea3d5e4b6469cdd3efb42840d32eb
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |   2 +-
 nixos/tests/sourcehut/builds.nix    |  54 +++++++++++++
 nixos/tests/sourcehut/default.nix   |   6 ++
 nixos/tests/sourcehut/git.nix       |  98 +++++++++++++++++++++++
 nixos/tests/sourcehut/sourcehut.nix | 116 ----------------------------
 5 files changed, 159 insertions(+), 117 deletions(-)
 create mode 100644 nixos/tests/sourcehut/builds.nix
 create mode 100644 nixos/tests/sourcehut/default.nix
 create mode 100644 nixos/tests/sourcehut/git.nix
 delete mode 100644 nixos/tests/sourcehut/sourcehut.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 62588d1f738b..14d3a45326ef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -768,7 +768,7 @@ in {
   solanum = handleTest ./solanum.nix {};
   sonarr = handleTest ./sonarr.nix {};
   sonic-server = handleTest ./sonic-server.nix {};
-  sourcehut = handleTest ./sourcehut/sourcehut.nix {};
+  sourcehut = handleTest ./sourcehut {};
   spacecookie = handleTest ./spacecookie.nix {};
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
   sqlite3-to-mysql = handleTest ./sqlite3-to-mysql.nix {};
diff --git a/nixos/tests/sourcehut/builds.nix b/nixos/tests/sourcehut/builds.nix
new file mode 100644
index 000000000000..f1f928ecc3d0
--- /dev/null
+++ b/nixos/tests/sourcehut/builds.nix
@@ -0,0 +1,54 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }:
+let
+  domain = "sourcehut.localdomain";
+in
+{
+  name = "sourcehut";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ tomberek nessdoor ];
+
+  nodes.machine = { config, pkgs, nodes, ... }: {
+    imports = [
+      ./nodes/common.nix
+    ];
+
+    networking.domain = domain;
+    networking.extraHosts = ''
+      ${config.networking.primaryIPAddress} builds.${domain}
+      ${config.networking.primaryIPAddress} meta.${domain}
+    '';
+
+    services.sourcehut = {
+      builds = {
+        enable = true;
+        # FIXME: see why it does not seem to activate fully.
+        #enableWorker = true;
+        images = { };
+      };
+
+      settings."builds.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "buildsrht-oauth-client-secret" "2260e9c4d9b8dcedcef642860e0504bc";
+        oauth-client-id = "299db9f9c2013170";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("Check whether meta comes up"):
+         machine.wait_for_unit("metasrht-api.service")
+         machine.wait_for_unit("metasrht.service")
+         machine.wait_for_unit("metasrht-webhooks.service")
+         machine.wait_for_open_port(5000)
+         machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
+         machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
+
+    with subtest("Check whether builds comes up"):
+         machine.wait_for_unit("buildsrht.service")
+         machine.wait_for_open_port(5002)
+         machine.succeed("curl -sL http://localhost:5002 | grep builds.${domain}")
+         #machine.wait_for_unit("buildsrht-worker.service")
+  '';
+})
diff --git a/nixos/tests/sourcehut/default.nix b/nixos/tests/sourcehut/default.nix
new file mode 100644
index 000000000000..04f1551d70d9
--- /dev/null
+++ b/nixos/tests/sourcehut/default.nix
@@ -0,0 +1,6 @@
+{ system, pkgs, ... }:
+
+{
+  git = import ./git.nix { inherit system pkgs; };
+  builds = import ./builds.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/sourcehut/git.nix b/nixos/tests/sourcehut/git.nix
new file mode 100644
index 000000000000..cb3ca57ddf62
--- /dev/null
+++ b/nixos/tests/sourcehut/git.nix
@@ -0,0 +1,98 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }:
+let
+  domain = "sourcehut.localdomain";
+in
+{
+  name = "sourcehut";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ tomberek nessdoor ];
+
+  nodes.machine = { config, pkgs, nodes, ... }: {
+    imports = [
+      ./nodes/common.nix
+    ];
+
+    networking.domain = domain;
+    networking.extraHosts = ''
+      ${config.networking.primaryIPAddress} git.${domain}
+      ${config.networking.primaryIPAddress} meta.${domain}
+    '';
+
+    services.sourcehut = {
+      git.enable = true;
+      settings."git.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "gitsrht-oauth-client-secret" "3597288dc2c716e567db5384f493b09d";
+        oauth-client-id = "d07cb713d920702e";
+      };
+    };
+
+    environment.systemPackages = with pkgs; [
+      git
+    ];
+  };
+
+  testScript =
+    let
+      userName = "nixos-test";
+      userPass = "AutoNixosTestPwd";
+      hutConfig = pkgs.writeText "hut-config" ''
+        instance "${domain}" {
+          # Will be replaced at runtime with the generated token
+          access-token "OAUTH-TOKEN"
+        }
+      '';
+      sshConfig = pkgs.writeText "ssh-config" ''
+        Host git.${domain}
+             IdentityFile = ~/.ssh/id_rsa
+      '';
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+      # For some reason, OpenSSH fails to start on boot with code 226/NAMESPACE
+      machine.systemctl("start sshd.service")
+      machine.wait_for_unit("sshd.service")
+
+      with subtest("Check whether meta comes up"):
+           machine.wait_for_unit("metasrht-api.service")
+           machine.wait_for_unit("metasrht.service")
+           machine.wait_for_unit("metasrht-webhooks.service")
+           machine.wait_for_open_port(5000)
+           machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
+           machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
+
+      with subtest("Create a new user account and OAuth access key"):
+           machine.succeed("echo ${userPass} | metasrht-manageuser -ps -e ${userName}@${domain}\
+                            -t active_paying ${userName}");
+           (_, token) = machine.execute("srht-gen-oauth-tok -i ${domain} -q ${userName} ${userPass}")
+           token = token.strip().replace("/", r"\\/") # Escape slashes in token before passing it to sed
+           machine.execute("mkdir -p ~/.config/hut/")
+           machine.execute("sed s/OAUTH-TOKEN/" + token + "/ ${hutConfig} > ~/.config/hut/config")
+
+      with subtest("Check whether git comes up"):
+           machine.wait_for_unit("gitsrht-api.service")
+           machine.wait_for_unit("gitsrht.service")
+           machine.wait_for_unit("gitsrht-webhooks.service")
+           machine.succeed("curl -sL http://git.${domain} | grep git.${domain}")
+
+      with subtest("Add an SSH key for Git access"):
+           machine.execute("ssh-keygen -q -N \"\" -t rsa -f ~/.ssh/id_rsa")
+           machine.execute("cat ${sshConfig} > ~/.ssh/config")
+           machine.succeed("hut meta ssh-key create ~/.ssh/id_rsa.pub")
+
+      with subtest("Create a new repo and push contents to it"):
+           machine.execute("git init test")
+           machine.execute("echo \"Hello world!\" > test/hello.txt")
+           machine.execute("cd test && git add .")
+           machine.execute("cd test && git commit -m \"Initial commit\"")
+           machine.execute("cd test && git tag v0.1")
+           machine.succeed("cd test && git remote add origin gitsrht@git.${domain}:~${userName}/test")
+           machine.execute("( echo -n 'git.${domain} '; cat /etc/ssh/ssh_host_ed25519_key.pub ) > ~/.ssh/known_hosts")
+           machine.succeed("hut git create test")
+           machine.succeed("cd test && git push --tags --set-upstream origin master")
+
+      with subtest("Verify that the repo is downloadable and its contents match the original"):
+           machine.succeed("curl https://git.${domain}/~${userName}/test/archive/v0.1.tar.gz | tar -xz")
+           machine.succeed("diff test-v0.1/hello.txt test/hello.txt")
+    '';
+})
diff --git a/nixos/tests/sourcehut/sourcehut.nix b/nixos/tests/sourcehut/sourcehut.nix
deleted file mode 100644
index e704f2a4e9e0..000000000000
--- a/nixos/tests/sourcehut/sourcehut.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-import ../make-test-python.nix ({ pkgs, lib, ... }:
-let
-  domain = "sourcehut.localdomain";
-in
-{
-  name = "sourcehut";
-
-  meta.maintainers = with pkgs.lib.maintainers; [ tomberek nessdoor ];
-
-  nodes.machine = { config, pkgs, nodes, ... }: {
-    imports = [
-      ./nodes/common.nix
-    ];
-
-    networking.domain = domain;
-    networking.extraHosts = ''
-      ${config.networking.primaryIPAddress} builds.${domain}
-      ${config.networking.primaryIPAddress} git.${domain}
-      ${config.networking.primaryIPAddress} meta.${domain}
-    '';
-
-    services.sourcehut = {
-      builds = {
-        enable = true;
-        # FIXME: see why it does not seem to activate fully.
-        #enableWorker = true;
-        images = { };
-      };
-      git.enable = true;
-
-      settings."builds.sr.ht" = {
-        oauth-client-secret = pkgs.writeText "buildsrht-oauth-client-secret" "2260e9c4d9b8dcedcef642860e0504bc";
-        oauth-client-id = "299db9f9c2013170";
-      };
-      settings."git.sr.ht" = {
-        oauth-client-secret = pkgs.writeText "gitsrht-oauth-client-secret" "3597288dc2c716e567db5384f493b09d";
-        oauth-client-id = "d07cb713d920702e";
-      };
-    };
-
-    environment.systemPackages = with pkgs; [
-      git
-    ];
-  };
-
-  testScript =
-    let
-      userName = "nixos-test";
-      userPass = "AutoNixosTestPwd";
-      hutConfig = pkgs.writeText "hut-config" ''
-        instance "${domain}" {
-          # Will be replaced at runtime with the generated token
-          access-token "OAUTH-TOKEN"
-        }
-      '';
-      sshConfig = pkgs.writeText "ssh-config" ''
-        Host git.${domain}
-             IdentityFile = ~/.ssh/id_rsa
-      '';
-    in
-    ''
-      start_all()
-      machine.wait_for_unit("multi-user.target")
-      # For some reason, OpenSSH fails to start on boot with code 226/NAMESPACE
-      machine.systemctl("start sshd.service")
-      machine.wait_for_unit("sshd.service")
-
-      with subtest("Check whether meta comes up"):
-           machine.wait_for_unit("metasrht-api.service")
-           machine.wait_for_unit("metasrht.service")
-           machine.wait_for_unit("metasrht-webhooks.service")
-           machine.wait_for_open_port(5000)
-           machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
-           machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
-
-      with subtest("Create a new user account and OAuth access key"):
-           machine.succeed("echo ${userPass} | metasrht-manageuser -ps -e ${userName}@${domain}\
-                            -t active_paying ${userName}");
-           (_, token) = machine.execute("srht-gen-oauth-tok -i ${domain} -q ${userName} ${userPass}")
-           token = token.strip().replace("/", r"\\/") # Escape slashes in token before passing it to sed
-           machine.execute("mkdir -p ~/.config/hut/")
-           machine.execute("sed s/OAUTH-TOKEN/" + token + "/ ${hutConfig} > ~/.config/hut/config")
-
-      with subtest("Check whether git comes up"):
-           machine.wait_for_unit("gitsrht-api.service")
-           machine.wait_for_unit("gitsrht.service")
-           machine.wait_for_unit("gitsrht-webhooks.service")
-           machine.succeed("curl -sL http://git.${domain} | grep git.${domain}")
-
-      with subtest("Add an SSH key for Git access"):
-           machine.execute("ssh-keygen -q -N \"\" -t rsa -f ~/.ssh/id_rsa")
-           machine.execute("cat ${sshConfig} > ~/.ssh/config")
-           machine.succeed("hut meta ssh-key create ~/.ssh/id_rsa.pub")
-
-      with subtest("Create a new repo and push contents to it"):
-           machine.execute("git init test")
-           machine.execute("echo \"Hello world!\" > test/hello.txt")
-           machine.execute("cd test && git add .")
-           machine.execute("cd test && git commit -m \"Initial commit\"")
-           machine.execute("cd test && git tag v0.1")
-           machine.succeed("cd test && git remote add origin gitsrht@git.${domain}:~${userName}/test")
-           machine.execute("( echo -n 'git.${domain} '; cat /etc/ssh/ssh_host_ed25519_key.pub ) > ~/.ssh/known_hosts")
-           machine.succeed("hut git create test")
-           machine.succeed("cd test && git push --tags --set-upstream origin master")
-
-      with subtest("Verify that the repo is downloadable and its contents match the original"):
-           machine.succeed("curl https://git.${domain}/~${userName}/test/archive/v0.1.tar.gz | tar -xz")
-           machine.succeed("diff test-v0.1/hello.txt test/hello.txt")
-
-      with subtest("Check whether builds comes up"):
-           machine.wait_for_unit("buildsrht.service")
-           machine.wait_for_open_port(5002)
-           machine.succeed("curl -sL http://localhost:5002 | grep builds.${domain}")
-           #machine.wait_for_unit("buildsrht-worker.service")
-    '';
-})
