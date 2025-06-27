From: "spotdemo4" <me@trev.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bobgen: init at 0.42.0
Date: Fri, 27 Jun 2025 06:53:26 +0000
Message-ID: <420450.patch.44ec67a335e1@nixpkgs.nixlore.dev>
In-Reply-To: <420450@nixpkgs.nixlore.dev>
References: <420450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420450/commits/44ec67a335e10fad6f664c1839fcf906d920650b
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bobgen/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bo/bobgen/package.nix

diff --git a/pkgs/by-name/bo/bobgen/package.nix b/pkgs/by-name/bo/bobgen/package.nix
new file mode 100644
index 000000000000..ddb7529aac7b
--- /dev/null
+++ b/pkgs/by-name/bo/bobgen/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bobgen";
+  version = "0.42.0";
+
+  src = fetchFromGitHub {
+    owner = "stephenafamo";
+    repo = "bob";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-reTvQDUqsRmdl0RyCWoUoF8dc/ZrSZxR8x8++VC4H3A=";
+  };
+
+  vendorHash = "sha256-Jqlah37+tfNqsgeL/MnbVUmSfU2JWMJDb9AQrEqXnXU=";
+
+  subPackages = [
+    "gen/bobgen-sql"
+    "gen/bobgen-psql"
+    "gen/bobgen-mysql"
+    "gen/bobgen-sqlite"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SQL query builder and ORM/Factory generator for Go";
+    homepage = "https://github.com/stephenafamo/bob";
+    changelog = "https://github.com/stephenafamo/bob/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      spotdemo4
+    ];
+    platforms = lib.platforms.all;
+  };
+})
