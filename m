From: "Wolf Mermelstein" <wolfmermelstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add 404wolf
Date: Wed, 07 Aug 2024 00:58:11 +0000
Message-ID: <332859.patch.231d5a72680d@nixpkgs.nixlore.dev>
In-Reply-To: <332859@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859/commits/231d5a72680de8afb3698dd7cad3173e5a8a11ea
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mailsy init at 5.0.0
---
 maintainers/maintainer-list.nix              |  6 ++++
 pkgs/by-name/ma/mailsy/fix-file-lookup.patch | 22 ++++++++++++++
 pkgs/by-name/ma/mailsy/package.nix           | 32 ++++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ma/mailsy/fix-file-lookup.patch
 create mode 100644 pkgs/by-name/ma/mailsy/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c8a054597e5a..216da9fa3776 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -212,6 +212,12 @@
     githubId = 882455;
     name = "Elliot Cameron";
   };
+  _404wolf = {
+    email = "wolfmermelstein@gmail.com";
+    github = "404wolf";
+    githubId = 108041238;
+    name = "Wolf Mermelstein";
+  };
   _414owen = {
     email = "owen@owen.cafe";
     github = "414owen";
diff --git a/pkgs/by-name/ma/mailsy/fix-file-lookup.patch b/pkgs/by-name/ma/mailsy/fix-file-lookup.patch
new file mode 100644
index 000000000000..916c11c0be59
--- /dev/null
+++ b/pkgs/by-name/ma/mailsy/fix-file-lookup.patch
@@ -0,0 +1,22 @@
+--- $src/utils/index.js	2024-08-06 19:13:25.329421171 -0400
++++ $src/utils/index.js	2024-08-06 19:14:10.896022059 -0400
+@@ -10,7 +10,7 @@
+ 
+ const dirname = path.dirname(fileURLToPath(import.meta.url));
+ 
+-const adapter = new JSONFile(path.join(dirname, "../data/account.json"));
++const adapter = new JSONFile(path.join(process.cwd(), "account.json"));
+ 
+ const db = new Low(adapter);
+ 
+@@ -142,7 +142,7 @@
+     });
+ 
+     // delete the account.json file
+-    await fs.unlink(path.join(dirname, "../data/account.json"));
++    await fs.unlink(path.join(process.cwd(), "account.json"));
+ 
+     // stop the spinner
+     spinner.stop();
+
+
diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
new file mode 100644
index 000000000000..b662a9bb28b8
--- /dev/null
+++ b/pkgs/by-name/ma/mailsy/package.nix
@@ -0,0 +1,32 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+buildNpmPackage rec {
+  pname = "mailsy";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "BalliAsghar";
+    repo = "Mailsy";
+    rev = version;
+    hash = "sha256-RnOWvu023SOcN83xEEkYFwgDasOmkMwSzJ/QYjvTBDo=";
+  };
+
+  npmDepsHash = "sha256-ljmqNmLvRHPdsKyOdDfECBXHTIExM6nPZF45lqV+pDM=";
+
+  npmFlags = ["--legacy-peer-deps"];
+
+  dontNpmBuild = true;
+
+  patches = [./fix-file-lookup.patch];
+
+  meta = with lib; {
+    description = "Quickly generate a disposable email straight from terminal";
+    mainProgram = "mailsy";
+    homepage = "https://fig.io/manual/mailsy";
+    license = licenses.mit;
+    maintainers = [maintainers._404wolf];
+  };
+}
