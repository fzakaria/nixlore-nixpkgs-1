From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests: harmonize user lingering approaches
Date: Mon, 16 Oct 2023 04:06:10 +0000
Message-ID: <261319.patch.3d221d608bc3@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/3d221d608bc3f1571b6f7e5abce67f501cb72151
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-rootless.nix             |  13 +-
 nixos/tests/jotta-cli.nix                   |  13 +-
 nixos/tests/livebook-service.nix            |  11 +-
 nixos/tests/maestral.nix                    |   9 +-
 nixos/tests/monado.nix                      |  19 +-
 nixos/tests/podman/default.nix              | 288 ++++++++++----------
 nixos/tests/systemd-user-tmpfiles-rules.nix |  31 ++-
 7 files changed, 202 insertions(+), 182 deletions(-)

diff --git a/nixos/tests/docker-rootless.nix b/nixos/tests/docker-rootless.nix
index a2e6a52ca13c..95b47ef38aaa 100644
--- a/nixos/tests/docker-rootless.nix
+++ b/nixos/tests/docker-rootless.nix
@@ -14,6 +14,7 @@
 
         users.users.alice = {
           uid = 1000;
+          linger = true;
           isNormalUser = true;
         };
       };
@@ -23,20 +24,22 @@
     { nodes, ... }:
     let
       user = nodes.machine.config.users.users.alice;
+      runtimeUID = "$(id -u ${user.name})";
+      runtimeDir = "/run/user/${runtimeUID}";
       sudo = lib.concatStringsSep " " [
-        "XDG_RUNTIME_DIR=/run/user/${toString user.uid}"
-        "DOCKER_HOST=unix:///run/user/${toString user.uid}/docker.sock"
+        "XDG_RUNTIME_DIR=${runtimeDir}"
+        "DOCKER_HOST=unix:///${runtimeDir}/docker.sock"
         "sudo"
         "--preserve-env=XDG_RUNTIME_DIR,DOCKER_HOST"
         "-u"
-        "alice"
+        user.name
       ];
     in
     ''
       machine.wait_for_unit("multi-user.target")
 
-      machine.succeed("loginctl enable-linger alice")
-      machine.wait_until_succeeds("${sudo} systemctl --user is-active docker.service")
+      machine.wait_for_unit("user@${runtimeUID}")
+      machine.wait_for_unit("docker.service", "${user.name}")
 
       machine.succeed("tar cv --files-from /dev/null | ${sudo} docker import - scratchimg")
       machine.succeed(
diff --git a/nixos/tests/jotta-cli.nix b/nixos/tests/jotta-cli.nix
index 27f576f93a53..6528f0646bae 100644
--- a/nixos/tests/jotta-cli.nix
+++ b/nixos/tests/jotta-cli.nix
@@ -9,25 +9,26 @@ import ./make-test-python.nix (
       { pkgs, ... }:
       {
         services.jotta-cli.enable = true;
+        users.users.alice.linger = true;
         imports = [ ./common/user-account.nix ];
       };
 
     testScript =
       { nodes, ... }:
       let
-        uid = toString nodes.machine.users.users.alice.uid;
+        user = nodes.machine.users.users.alice;
+        runtimeUID = "$(id -u ${user.name})";
       in
       ''
         machine.start()
 
-        machine.succeed("loginctl enable-linger alice")
-        machine.wait_for_unit("user@${uid}.service")
+        machine.wait_for_unit("user@${runtimeUID}.service")
 
-        machine.wait_for_unit("jottad.service", "alice")
-        machine.wait_for_open_unix_socket("/run/user/${uid}/jottad/jottad.socket")
+        machine.wait_for_unit("jottad.service", "${user.name}")
+        machine.wait_for_open_unix_socket("/run/user/${runtimeUID}/jottad/jottad.socket")
 
         # "jotta-cli version" should fail if jotta-cli cannot connect to jottad
-        machine.succeed('XDG_RUNTIME_DIR=/run/user/${uid} su alice -c "jotta-cli version"')
+        machine.succeed('XDG_RUNTIME_DIR=/run/user/${runtimeUID} su ${user.name} -c "jotta-cli version"')
       '';
   }
 )
diff --git a/nixos/tests/livebook-service.nix b/nixos/tests/livebook-service.nix
index 140b056c48d4..d492928498cd 100644
--- a/nixos/tests/livebook-service.nix
+++ b/nixos/tests/livebook-service.nix
@@ -20,6 +20,8 @@ import ./make-test-python.nix (
               LIVEBOOK_PASSWORD = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
             '';
           };
+
+          users.users.alice.linger = true;
         };
     };
 
@@ -27,19 +29,20 @@ import ./make-test-python.nix (
       { nodes, ... }:
       let
         user = nodes.machine.users.users.alice;
+        runtimeUID = "$(id -u ${user.name})";
         sudo = lib.concatStringsSep " " [
-          "XDG_RUNTIME_DIR=/run/user/${toString user.uid}"
+          "XDG_RUNTIME_DIR=/run/user/${runtimeUID}"
           "sudo"
           "--preserve-env=XDG_RUNTIME_DIR"
           "-u"
-          "alice"
+          user.name
         ];
       in
       ''
         machine.wait_for_unit("multi-user.target")
 
-        machine.succeed("loginctl enable-linger alice")
-        machine.wait_until_succeeds("${sudo} systemctl --user is-active livebook.service")
+        machine.wait_for_unit("user@${runtimeUID}")
+        machine.wait_for_unit("livebook.service", "${user.name}")
         machine.wait_for_open_port(20123, timeout=10)
 
         machine.succeed("curl -L localhost:20123 | grep 'Type password'")
diff --git a/nixos/tests/maestral.nix b/nixos/tests/maestral.nix
index aa510897d0d7..24910c1233d3 100644
--- a/nixos/tests/maestral.nix
+++ b/nixos/tests/maestral.nix
@@ -27,10 +27,11 @@ import ./make-test-python.nix (
               wantedBy = [ "default.target" ];
               serviceConfig.ExecStart = "${pkgs.maestral}/bin/maestral start --foreground";
             };
+            users.users.alice.linger = true;
           };
 
         gui =
-          { ... }:
+          { config, ... }:
           common {
             services.xserver = {
               enable = true;
@@ -43,7 +44,7 @@ import ./make-test-python.nix (
               defaultSession = "plasma";
               autoLogin = {
                 enable = true;
-                user = "alice";
+                user = config.users.users.alice.name;
               };
             };
 
@@ -67,9 +68,7 @@ import ./make-test-python.nix (
         start_all()
 
         with subtest("CLI"):
-          # we need SOME way to give the user an active login session
-          cli.execute("loginctl enable-linger ${user.name}")
-          cli.systemctl("start user@${toString user.uid}")
+          cli.wait_for_unit("user@${toString user.uid}")
           cli.wait_for_unit("maestral.service", "${user.name}")
 
         with subtest("GUI"):
diff --git a/nixos/tests/monado.nix b/nixos/tests/monado.nix
index 9b7e636d1f66..1bc85b857d9f 100644
--- a/nixos/tests/monado.nix
+++ b/nixos/tests/monado.nix
@@ -10,6 +10,7 @@ import ./make-test-python.nix (
         hardware.graphics.enable = true;
         users.users.alice = {
           isNormalUser = true;
+          linger = true;
           uid = 1000;
         };
 
@@ -28,24 +29,24 @@ import ./make-test-python.nix (
     testScript =
       { nodes, ... }:
       let
-        userId = toString nodes.machine.users.users.alice.uid;
-        runtimePath = "/run/user/${userId}";
+        user = nodes.machine.users.users.alice;
+        runtimeUID = "$(id -u ${user.name})";
+        runtimePath = "/run/user/${runtimeUID}";
       in
       ''
         # for defaultRuntime
         machine.succeed("stat /etc/xdg/openxr/1/active_runtime.json")
 
-        machine.succeed("loginctl enable-linger alice")
-        machine.wait_for_unit("user@${userId}.service")
+        machine.wait_for_unit("user@${runtimeUID}.service")
 
-        machine.wait_for_unit("monado.socket", "alice")
-        machine.systemctl("start monado.service", "alice")
-        machine.wait_for_unit("monado.service", "alice")
+        machine.wait_for_unit("monado.socket", "${user.name}")
+        machine.systemctl("start monado.service", "${user.name}")
+        machine.wait_for_unit("monado.service", "${user.name}")
 
         # for forceDefaultRuntime
-        machine.succeed("stat /home/alice/.config/openxr/1/active_runtime.json")
+        machine.succeed("stat ~${user.name}/.config/openxr/1/active_runtime.json")
 
-        machine.succeed("su -- alice -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")
+        machine.succeed("su -- ${user.name} -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")
       '';
   }
 )
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 164f769b1fb0..dff70510a2e5 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -39,6 +39,7 @@ import ../make-test-python.nix (
 
           users.users.alice = {
             isNormalUser = true;
+            linger = true;
           };
         };
       dns =
@@ -70,147 +71,150 @@ import ../make-test-python.nix (
         };
     };
 
-    testScript = ''
-      import shlex
-
-
-      def su_cmd(cmd, user = "alice"):
-          cmd = shlex.quote(cmd)
-          return f"su {user} -l -c {cmd}"
-
-
-      rootful.wait_for_unit("sockets.target")
-      rootless.wait_for_unit("sockets.target")
-      dns.wait_for_unit("sockets.target")
-      docker.wait_for_unit("sockets.target")
-      start_all()
-
-      with subtest("Run container as root with runc"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
-      with subtest("Run container as root with crun"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
-      with subtest("Run container as root with the default backend"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
-      # start systemd session for rootless
-      rootless.succeed("loginctl enable-linger alice")
-      rootless.succeed(su_cmd("whoami"))
-      rootless.sleep(1)
-
-      with subtest("Run container rootless with runc"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
-      with subtest("Run container rootless with crun"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
-      with subtest("Run container rootless with the default backend"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
-      with subtest("rootlessport"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run -d -p 9000:8888 --name=rootlessport -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep rootlessport"))
-          rootless.wait_until_succeeds(su_cmd("${pkgs.curl}/bin/curl localhost:9000 | grep Testing"))
-          rootless.succeed(su_cmd("podman stop rootlessport"))
-          rootless.succeed(su_cmd("podman rm rootlessport"))
-
-      with subtest("Run container with init"):
-          rootful.succeed(
-              "tar cv -C ${pkgs.pkgsStatic.busybox} . | podman import - busybox"
-          )
-          pid = rootful.succeed("podman run --rm busybox readlink /proc/self").strip()
-          assert pid == "1"
-          pid = rootful.succeed("podman run --rm --init busybox readlink /proc/self").strip()
-          assert pid == "2"
-
-      with subtest("aardvark-dns"):
-          dns.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          dns.succeed(
-              "podman run -d --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
-          )
-          dns.succeed("podman ps | grep webserver")
-          dns.wait_until_succeeds(
-              "podman run --rm --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
-          )
-          dns.succeed("podman stop webserver")
-          dns.succeed("podman rm webserver")
-
-      with subtest("A podman member can use the docker cli"):
-          docker.succeed(su_cmd("docker version"))
-
-      with subtest("Run container via docker cli"):
-          docker.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          docker.succeed(
-            "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
-          )
-          docker.succeed("docker ps | grep sleeping")
-          docker.succeed("podman ps | grep sleeping")
-          docker.succeed("docker stop sleeping")
-          docker.succeed("docker rm sleeping")
-
-      with subtest("A podman non-member can not use the docker cli"):
-          docker.fail(su_cmd("docker version", user="mallory"))
-
-      with subtest("A rootless quadlet container service is created"):
-          dir = "/home/alice/.config/containers/systemd"
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(su_cmd(f"mkdir -p {dir}"))
-          rootless.succeed(su_cmd(f"cp -f ${quadletContainerFile} {dir}/quadlet.container"))
-          rootless.systemctl("daemon-reload", "alice")
-          rootless.systemctl("start quadlet", "alice")
-          rootless.wait_until_succeeds(su_cmd("podman ps | grep quadlet"), timeout=20)
-          rootless.systemctl("stop quadlet", "alice")
-
-      # TODO: add docker-compose test
-
-    '';
+    testScript =
+      { nodes, ... }:
+      let
+        user = nodes.machine.users.users.alice;
+      in
+      ''
+        import shlex
+
+
+        def su_cmd(cmd, user = "${user.name}"):
+            cmd = shlex.quote(cmd)
+            return f"su {user} -l -c {cmd}"
+
+
+        rootful.wait_for_unit("sockets.target")
+        rootless.wait_for_unit("sockets.target")
+        dns.wait_for_unit("sockets.target")
+        docker.wait_for_unit("sockets.target")
+        start_all()
+
+        with subtest("Run container as root with runc"):
+            rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+            rootful.succeed(
+                "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            )
+            rootful.succeed("podman ps | grep sleeping")
+            rootful.succeed("podman stop sleeping")
+            rootful.succeed("podman rm sleeping")
+
+        with subtest("Run container as root with crun"):
+            rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+            rootful.succeed(
+                "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            )
+            rootful.succeed("podman ps | grep sleeping")
+            rootful.succeed("podman stop sleeping")
+            rootful.succeed("podman rm sleeping")
+
+        with subtest("Run container as root with the default backend"):
+            rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+            rootful.succeed(
+                "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            )
+            rootful.succeed("podman ps | grep sleeping")
+            rootful.succeed("podman stop sleeping")
+            rootful.succeed("podman rm sleeping")
+
+        # wait for systemd user session for rootless
+        rootless.wait_for_unit("user@$(id -u ${user.name})")
+
+        with subtest("Run container rootless with runc"):
+            rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+            rootless.succeed(
+                su_cmd(
+                    "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                )
+            )
+            rootless.succeed(su_cmd("podman ps | grep sleeping"))
+            rootless.succeed(su_cmd("podman stop sleeping"))
+            rootless.succeed(su_cmd("podman rm sleeping"))
+
+        with subtest("Run container rootless with crun"):
+            rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+            rootless.succeed(
+                su_cmd(
+                    "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                )
+            )
+            rootless.succeed(su_cmd("podman ps | grep sleeping"))
+            rootless.succeed(su_cmd("podman stop sleeping"))
+            rootless.succeed(su_cmd("podman rm sleeping"))
+
+        with subtest("Run container rootless with the default backend"):
+            rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+            rootless.succeed(
+                su_cmd(
+                    "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                )
+            )
+            rootless.succeed(su_cmd("podman ps | grep sleeping"))
+            rootless.succeed(su_cmd("podman stop sleeping"))
+            rootless.succeed(su_cmd("podman rm sleeping"))
+
+        with subtest("rootlessport"):
+            rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+            rootless.succeed(
+                su_cmd(
+                    "podman run -d -p 9000:8888 --name=rootlessport -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
+                )
+            )
+            rootless.succeed(su_cmd("podman ps | grep rootlessport"))
+            rootless.wait_until_succeeds(su_cmd("${pkgs.curl}/bin/curl localhost:9000 | grep Testing"))
+            rootless.succeed(su_cmd("podman stop rootlessport"))
+            rootless.succeed(su_cmd("podman rm rootlessport"))
+
+        with subtest("Run container with init"):
+            rootful.succeed(
+                "tar cv -C ${pkgs.pkgsStatic.busybox} . | podman import - busybox"
+            )
+            pid = rootful.succeed("podman run --rm busybox readlink /proc/self").strip()
+            assert pid == "1"
+            pid = rootful.succeed("podman run --rm --init busybox readlink /proc/self").strip()
+            assert pid == "2"
+
+        with subtest("aardvark-dns"):
+            dns.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+            dns.succeed(
+                "podman run -d --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
+            )
+            dns.succeed("podman ps | grep webserver")
+            dns.wait_until_succeeds(
+                "podman run --rm --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
+            )
+            dns.succeed("podman stop webserver")
+            dns.succeed("podman rm webserver")
+
+        with subtest("A podman member can use the docker cli"):
+            docker.succeed(su_cmd("docker version"))
+
+        with subtest("Run container via docker cli"):
+            docker.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+            docker.succeed(
+              "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+            )
+            docker.succeed("docker ps | grep sleeping")
+            docker.succeed("podman ps | grep sleeping")
+            docker.succeed("docker stop sleeping")
+            docker.succeed("docker rm sleeping")
+
+        with subtest("A podman non-member can not use the docker cli"):
+            docker.fail(su_cmd("docker version", user="mallory"))
+
+        with subtest("A rootless quadlet container service is created"):
+            dir = "~${user.name}/.config/containers/systemd"
+            rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+            rootless.succeed(su_cmd(f"mkdir -p {dir}"))
+            rootless.succeed(su_cmd(f"cp -f ${quadletContainerFile} {dir}/quadlet.container"))
+            rootless.systemctl("daemon-reload", "${user.name}")
+            rootless.systemctl("start quadlet", "${user.name}")
+            rootless.wait_until_succeeds(su_cmd("podman ps | grep quadlet"), timeout=20)
+            rootless.systemctl("stop quadlet", "${user.name}")
+
+        # TODO: add docker-compose test
+
+      '';
   }
 )
diff --git a/nixos/tests/systemd-user-tmpfiles-rules.nix b/nixos/tests/systemd-user-tmpfiles-rules.nix
index 6e11e9d4e5f6..4319f01e6f31 100644
--- a/nixos/tests/systemd-user-tmpfiles-rules.nix
+++ b/nixos/tests/systemd-user-tmpfiles-rules.nix
@@ -11,8 +11,14 @@ import ./make-test-python.nix (
       { ... }:
       {
         users.users = {
-          alice.isNormalUser = true;
-          bob.isNormalUser = true;
+          alice = {
+            isNormalUser = true;
+            linger = true;
+          };
+          bob = {
+            isNormalUser = true;
+            linger = true;
+          };
         };
 
         systemd.user.tmpfiles = {
@@ -26,17 +32,20 @@ import ./make-test-python.nix (
       };
 
     testScript =
-      { ... }:
+      { nodes, ... }:
+      let
+        inherit (nodes.machine.users.users) alice bob;
+      in
       ''
-        machine.succeed("loginctl enable-linger alice bob")
-
-        machine.wait_until_succeeds("systemctl --user --machine=alice@ is-active systemd-tmpfiles-setup.service")
-        machine.succeed("[ -d ~alice/user_tmpfiles_created ]")
-        machine.succeed("[ -d ~alice/only_alice ]")
+        machine.wait_for_unit("user@$(id -u ${alice.name})")
+        machine.wait_for_unit("systemd-tmpfiles-setup.service", "${alice.name}")
+        machine.succeed("[ -d ~${alice.name}/user_tmpfiles_created ]")
+        machine.succeed("[ -d ~${alice.name}/only_alice ]")
 
-        machine.wait_until_succeeds("systemctl --user --machine=bob@ is-active systemd-tmpfiles-setup.service")
-        machine.succeed("[ -d ~bob/user_tmpfiles_created ]")
-        machine.succeed("[ ! -e ~bob/only_alice ]")
+        machine.wait_for_unit("user@$(id -u ${bob.name})")
+        machine.wait_for_unit("systemd-tmpfiles-setup.service", "${bob.name}")
+        machine.succeed("[ -d ~${bob.name}/user_tmpfiles_created ]")
+        machine.succeed("[ ! -e ~${bob.name}/only_alice ]")
       '';
   }
 )
