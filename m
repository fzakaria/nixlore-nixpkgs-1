From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.turborepo-remote-cache: init
Date: Thu, 08 May 2025 12:23:04 +0000
Message-ID: <405218.patch.bd3fc6d18645@nixpkgs.nixlore.dev>
In-Reply-To: <405218@nixpkgs.nixlore.dev>
References: <405218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405218/commits/bd3fc6d18645a6ce0be0d5acd60272ed1f83e5b9
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/turborepo-remote-cache.nix        | 65 +++++++++++++++++++
 .../tu/turborepo-remote-cache/package.nix     |  6 +-
 3 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/turborepo-remote-cache.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 109a14676734..8e21a71df7b4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1663,6 +1663,7 @@ in
   tuliprox = runTest ./tuliprox.nix;
   tuned = runTest ./tuned.nix;
   tuptime = runTest ./tuptime.nix;
+  turborepo-remote-cache = runTest ./turborepo-remote-cache.nix;
   turbovnc-headless-server = runTest ./turbovnc-headless-server.nix;
   turn-rs = runTest ./turn-rs.nix;
   tusd = runTest ./tusd/default.nix;
diff --git a/nixos/tests/turborepo-remote-cache.nix b/nixos/tests/turborepo-remote-cache.nix
new file mode 100644
index 000000000000..86cccd52c275
--- /dev/null
+++ b/nixos/tests/turborepo-remote-cache.nix
@@ -0,0 +1,65 @@
+{ lib, ... }:
+
+let
+  ports = {
+    turborepo-remote-cache = 8080;
+  };
+
+  token = "myrandomtoken";
+  team = "nixos-team";
+  # require('crypto').randomBytes(20).toString('hex');
+  artifactid = "82286e93a6f84e18a8fe4770c5a88b24653e7f59";
+in
+{
+  name = "turborepo-remote-cache";
+
+  nodes.machine = {
+    services.turborepo-remote-cache = {
+      enable = true;
+
+      environment = {
+        PORT = ports.turborepo-remote-cache;
+        TURBO_TEAM = team;
+        TURBO_TOKEN = token;
+      };
+    };
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("turborepo-remote-cache.service")
+    machine.wait_for_open_port(${toString ports.turborepo-remote-cache})
+
+    def read_json(input):
+      try:
+        return json.loads(input)
+      except Exception as e:
+        print(input)
+        raise e
+
+    out = read_json(machine.succeed("""curl 127.0.0.1:${toString ports.turborepo-remote-cache}/v8/artifacts/status? \
+      -H 'Content-Type: application/json' \
+      -H "Authorization: Bearer ${token}"
+      """))
+
+    if out["status"] != "enabled":
+      raise Exception(f"status is not enabled in response: {out}")
+
+    out = read_json(machine.succeed("""curl -X PUT "127.0.0.1:${toString ports.turborepo-remote-cache}/v8/artifacts/${artifactid}?teamId=${team}" \
+      -H "Authorization: Bearer ${token}" \
+      -H "Content-Type: application/octet-stream" \
+      -d 'myartifact'"""))
+    if "urls" not in out:
+      raise Exception(f"'urls' not in response: {out}")
+
+    out = machine.succeed("""curl 127.0.0.1:${toString ports.turborepo-remote-cache}/v8/artifacts/${artifactid}?teamId=${team} \
+      -H 'Content-Type: application/json' \
+      -H "Authorization: Bearer ${token}"
+      """)
+    if out != "myartifact":
+      raise Exception(f"reponse in not 'myartifact': {out}")
+  '';
+
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
index 9479a3b82fe6..0a151a358720 100644
--- a/pkgs/by-name/tu/turborepo-remote-cache/package.nix
+++ b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
@@ -9,6 +9,7 @@
   fetchPnpmDeps,
   makeWrapper,
   nix-update-script,
+  nixosTests,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "turborepo-remote-cache";
@@ -73,7 +74,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) turborepo-remote-cache; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     homepage = "https://github.com/ducktors/turborepo-remote-cache";
