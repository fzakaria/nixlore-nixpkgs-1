From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.wiki-js: migrate to runTest
Date: Sat, 29 Mar 2025 22:11:43 +0000
Message-ID: <394445.patch.5ae8e39ef773@nixpkgs.nixlore.dev>
In-Reply-To: <394445@nixpkgs.nixlore.dev>
References: <394445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394445/commits/5ae8e39ef773696126f9e9cd6f912299596d2b9c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/wiki-js.nix   | 300 +++++++++++++++++++-------------------
 2 files changed, 150 insertions(+), 152 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9b39343628e2..a2de5b12612d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1306,7 +1306,7 @@ in {
   weblate = handleTest ./web-apps/weblate.nix {};
   whisparr = handleTest ./whisparr.nix {};
   whoogle-search = handleTest ./whoogle-search.nix {};
-  wiki-js = handleTest ./wiki-js.nix {};
+  wiki-js = runTest ./wiki-js.nix;
   wine = handleTest ./wine.nix {};
   wireguard = handleTest ./wireguard {};
   wg-access-server = handleTest ./wg-access-server.nix {};
diff --git a/nixos/tests/wiki-js.nix b/nixos/tests/wiki-js.nix
index 9d5819ceff59..947f3a9afe9d 100644
--- a/nixos/tests/wiki-js.nix
+++ b/nixos/tests/wiki-js.nix
@@ -1,171 +1,169 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "wiki-js";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ ma27 ];
-    };
+{ pkgs, ... }:
+{
+  name = "wiki-js";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        virtualisation.memorySize = 2047;
-        services.wiki-js = {
-          enable = true;
-          settings.db.host = "/run/postgresql";
-          settings.db.user = "wiki-js";
-          settings.db.db = "wiki-js";
-          settings.logLevel = "debug";
-        };
-        services.postgresql = {
-          enable = true;
-          ensureDatabases = [ "wiki-js" ];
-          ensureUsers = [
-            {
-              name = "wiki-js";
-              ensureDBOwnership = true;
-            }
-          ];
-        };
-        systemd.services.wiki-js = {
-          requires = [ "postgresql.service" ];
-          after = [ "postgresql.service" ];
-        };
-        environment.systemPackages = with pkgs; [ jq ];
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.memorySize = 2047;
+      services.wiki-js = {
+        enable = true;
+        settings.db.host = "/run/postgresql";
+        settings.db.user = "wiki-js";
+        settings.db.db = "wiki-js";
+        settings.logLevel = "debug";
       };
-
-    testScript =
-      let
-        payloads.finalize = pkgs.writeText "finalize.json" (
-          builtins.toJSON {
-            adminEmail = "webmaster@example.com";
-            adminPassword = "notapassword";
-            adminPasswordConfirm = "notapassword";
-            siteUrl = "http://localhost:3000";
-            telemetry = false;
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "wiki-js" ];
+        ensureUsers = [
+          {
+            name = "wiki-js";
+            ensureDBOwnership = true;
           }
-        );
-        payloads.login = pkgs.writeText "login.json" (
-          builtins.toJSON [
-            {
-              operationName = null;
-              extensions = { };
-              query = ''
-                mutation ($username: String!, $password: String!, $strategy: String!) {
-                  authentication {
-                    login(username: $username, password: $password, strategy: $strategy) {
-                      responseResult {
-                        succeeded
-                        errorCode
-                        slug
-                        message
-                        __typename
-                      }
-                      jwt
-                      mustChangePwd
-                      mustProvideTFA
-                      mustSetupTFA
-                      continuationToken
-                      redirect
-                      tfaQRImage
+        ];
+      };
+      systemd.services.wiki-js = {
+        requires = [ "postgresql.service" ];
+        after = [ "postgresql.service" ];
+      };
+      environment.systemPackages = with pkgs; [ jq ];
+    };
+
+  testScript =
+    let
+      payloads.finalize = pkgs.writeText "finalize.json" (
+        builtins.toJSON {
+          adminEmail = "webmaster@example.com";
+          adminPassword = "notapassword";
+          adminPasswordConfirm = "notapassword";
+          siteUrl = "http://localhost:3000";
+          telemetry = false;
+        }
+      );
+      payloads.login = pkgs.writeText "login.json" (
+        builtins.toJSON [
+          {
+            operationName = null;
+            extensions = { };
+            query = ''
+              mutation ($username: String!, $password: String!, $strategy: String!) {
+                authentication {
+                  login(username: $username, password: $password, strategy: $strategy) {
+                    responseResult {
+                      succeeded
+                      errorCode
+                      slug
+                      message
                       __typename
                     }
+                    jwt
+                    mustChangePwd
+                    mustProvideTFA
+                    mustSetupTFA
+                    continuationToken
+                    redirect
+                    tfaQRImage
                     __typename
                   }
+                  __typename
                 }
-              '';
-              variables = {
-                password = "notapassword";
-                strategy = "local";
-                username = "webmaster@example.com";
-              };
-            }
-          ]
-        );
-        payloads.content = pkgs.writeText "content.json" (
-          builtins.toJSON [
-            {
-              extensions = { };
-              operationName = null;
-              query = ''
-                mutation ($content: String!, $description: String!, $editor: String!, $isPrivate: Boolean!, $isPublished: Boolean!, $locale: String!, $path: String!, $publishEndDate: Date, $publishStartDate: Date, $scriptCss: String, $scriptJs: String, $tags: [String]!, $title: String!) {
-                  pages {
-                    create(content: $content, description: $description, editor: $editor, isPrivate: $isPrivate, isPublished: $isPublished, locale: $locale, path: $path, publishEndDate: $publishEndDate, publishStartDate: $publishStartDate, scriptCss: $scriptCss, scriptJs: $scriptJs, tags: $tags, title: $title) {
-                      responseResult {
-                        succeeded
-                        errorCode
-                        slug
-                        message
-                        __typename
-                      }
-                      page {
-                        id
-                        updatedAt
-                        __typename
-                      }
+              }
+            '';
+            variables = {
+              password = "notapassword";
+              strategy = "local";
+              username = "webmaster@example.com";
+            };
+          }
+        ]
+      );
+      payloads.content = pkgs.writeText "content.json" (
+        builtins.toJSON [
+          {
+            extensions = { };
+            operationName = null;
+            query = ''
+              mutation ($content: String!, $description: String!, $editor: String!, $isPrivate: Boolean!, $isPublished: Boolean!, $locale: String!, $path: String!, $publishEndDate: Date, $publishStartDate: Date, $scriptCss: String, $scriptJs: String, $tags: [String]!, $title: String!) {
+                pages {
+                  create(content: $content, description: $description, editor: $editor, isPrivate: $isPrivate, isPublished: $isPublished, locale: $locale, path: $path, publishEndDate: $publishEndDate, publishStartDate: $publishStartDate, scriptCss: $scriptCss, scriptJs: $scriptJs, tags: $tags, title: $title) {
+                    responseResult {
+                      succeeded
+                      errorCode
+                      slug
+                      message
+                      __typename
+                    }
+                    page {
+                      id
+                      updatedAt
                       __typename
                     }
                     __typename
                   }
+                  __typename
                 }
-              '';
-              variables = {
-                content = "# Header\n\nHello world!";
-                description = "";
-                editor = "markdown";
-                isPrivate = false;
-                isPublished = true;
-                locale = "en";
-                path = "home";
-                publishEndDate = "";
-                publishStartDate = "";
-                scriptCss = "";
-                scriptJs = "";
-                tags = [ ];
-                title = "Hello world";
-              };
-            }
-          ]
-        );
-      in
-      ''
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
-        machine.wait_for_open_port(3000)
+              }
+            '';
+            variables = {
+              content = "# Header\n\nHello world!";
+              description = "";
+              editor = "markdown";
+              isPrivate = false;
+              isPublished = true;
+              locale = "en";
+              path = "home";
+              publishEndDate = "";
+              publishStartDate = "";
+              scriptCss = "";
+              scriptJs = "";
+              tags = [ ];
+              title = "Hello world";
+            };
+          }
+        ]
+      );
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(3000)
 
-        machine.succeed("curl -sSf localhost:3000")
+      machine.succeed("curl -sSf localhost:3000")
 
-        with subtest("Setup"):
-            result = machine.succeed(
-                "curl -sSf localhost:3000/finalize -X POST -d "
-                + "@${payloads.finalize} -H 'Content-Type: application/json' "
-                + "| jq .ok | xargs echo"
-            )
-            assert result.strip() == "true", f"Expected true, got {result}"
+      with subtest("Setup"):
+          result = machine.succeed(
+              "curl -sSf localhost:3000/finalize -X POST -d "
+              + "@${payloads.finalize} -H 'Content-Type: application/json' "
+              + "| jq .ok | xargs echo"
+          )
+          assert result.strip() == "true", f"Expected true, got {result}"
 
-            # During the setup the service gets restarted, so we use this
-            # to check if the setup is done.
-            machine.wait_until_fails("curl -sSf localhost:3000")
-            machine.wait_until_succeeds("curl -sSf localhost:3000")
+          # During the setup the service gets restarted, so we use this
+          # to check if the setup is done.
+          machine.wait_until_fails("curl -sSf localhost:3000")
+          machine.wait_until_succeeds("curl -sSf localhost:3000")
 
-        with subtest("Base functionality"):
-            auth = machine.succeed(
-                "curl -sSf localhost:3000/graphql -X POST "
-                + "-d @${payloads.login} -H 'Content-Type: application/json' "
-                + "| jq '.[0].data.authentication.login.jwt' | xargs echo"
-            ).strip()
+      with subtest("Base functionality"):
+          auth = machine.succeed(
+              "curl -sSf localhost:3000/graphql -X POST "
+              + "-d @${payloads.login} -H 'Content-Type: application/json' "
+              + "| jq '.[0].data.authentication.login.jwt' | xargs echo"
+          ).strip()
 
-            assert auth
+          assert auth
 
-            create = machine.succeed(
-                "curl -sSf localhost:3000/graphql -X POST "
-                + "-d @${payloads.content} -H 'Content-Type: application/json' "
-                + f"-H 'Authorization: Bearer {auth}' "
-                + "| jq '.[0].data.pages.create.responseResult.succeeded'|xargs echo"
-            )
-            assert create.strip() == "true", f"Expected true, got {create}"
+          create = machine.succeed(
+              "curl -sSf localhost:3000/graphql -X POST "
+              + "-d @${payloads.content} -H 'Content-Type: application/json' "
+              + f"-H 'Authorization: Bearer {auth}' "
+              + "| jq '.[0].data.pages.create.responseResult.succeeded'|xargs echo"
+          )
+          assert create.strip() == "true", f"Expected true, got {create}"
 
-        machine.shutdown()
-      '';
-  }
-)
+      machine.shutdown()
+    '';
+}
