From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] postgresql_{14..17}_neon: init
Date: Thu, 21 Dec 2023 18:56:32 +0000
Message-ID: <275877.patch.16fea9f5d8a3@nixpkgs.nixlore.dev>
In-Reply-To: <275877@nixpkgs.nixlore.dev>
References: <275877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275877/commits/16fea9f5d8a3e074ead027c4a2ee90cebede78e8
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/14_neon.nix | 19 +++++++++++++++++++
 pkgs/servers/sql/postgresql/15_neon.nix | 19 +++++++++++++++++++
 pkgs/servers/sql/postgresql/16_neon.nix | 19 +++++++++++++++++++
 pkgs/servers/sql/postgresql/17_neon.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  5 +++++
 5 files changed, 81 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/14_neon.nix
 create mode 100644 pkgs/servers/sql/postgresql/15_neon.nix
 create mode 100644 pkgs/servers/sql/postgresql/16_neon.nix
 create mode 100644 pkgs/servers/sql/postgresql/17_neon.nix

diff --git a/pkgs/servers/sql/postgresql/14_neon.nix b/pkgs/servers/sql/postgresql/14_neon.nix
new file mode 100644
index 000000000000..fa5ca5e07fc0
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/14_neon.nix
@@ -0,0 +1,19 @@
+let
+  neonRev = "2155cb165d05f617eb2c8ad7e43367189b627703";
+  base = import ./generic.nix {
+    version = "14.18";
+    rev = neonRev;
+    hash = "";
+  };
+in
+{ self, ... }@args:
+(base (args // { jitSupport = false; })).overrideAttrs (prev: {
+  pname = "postgresql-neon";
+  src = self.fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "postgres";
+    rev = neonRev;
+    hash = "sha256-bPAHFkkNB0J9fimYJ2RYflN1zOGsAcOD0VHGfMEex7g=";
+  };
+  doInstallCheck = false;
+})
diff --git a/pkgs/servers/sql/postgresql/15_neon.nix b/pkgs/servers/sql/postgresql/15_neon.nix
new file mode 100644
index 000000000000..b5c47d54e1ba
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/15_neon.nix
@@ -0,0 +1,19 @@
+let
+  neonRev = "2aaab3bb4a13557aae05bb2ae0ef0a132d0c4f85";
+  base = import ./generic.nix {
+    version = "15.13";
+    rev = neonRev;
+    hash = "";
+  };
+in
+{ self, ... }@args:
+(base (args // { jitSupport = false; })).overrideAttrs (prev: {
+  pname = "postgresql-neon";
+  src = self.fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "postgres";
+    rev = neonRev;
+    hash = "sha256-E+a7OsB7doDqGs9dwWhmD+fO1dgYB1nDvB33EDGl7gc=";
+  };
+  doInstallCheck = false;
+})
diff --git a/pkgs/servers/sql/postgresql/16_neon.nix b/pkgs/servers/sql/postgresql/16_neon.nix
new file mode 100644
index 000000000000..ae4f4abaa68a
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/16_neon.nix
@@ -0,0 +1,19 @@
+let
+  neonRev = "a42351fcd41ea01edede1daed65f651e838988fc";
+  base = import ./generic.nix {
+    version = "16.9";
+    rev = neonRev;
+    hash = "";
+  };
+in
+{ self, ... }@args:
+(base (args // { jitSupport = false; })).overrideAttrs (prev: {
+  pname = "postgresql-neon";
+  src = self.fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "postgres";
+    rev = neonRev;
+    hash = "sha256-G1FsFBeVFxUotk4b6oAYPz/DCjXCnirXQBZA77eaeIg=";
+  };
+  doInstallCheck = false;
+})
diff --git a/pkgs/servers/sql/postgresql/17_neon.nix b/pkgs/servers/sql/postgresql/17_neon.nix
new file mode 100644
index 000000000000..424810108a3d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/17_neon.nix
@@ -0,0 +1,19 @@
+let
+  neonRev = "1e01fcea2a6b38180021aa83e0051d95286d9096";
+  base = import ./generic.nix {
+    version = "17.5";
+    rev = neonRev;
+    hash = "";
+  };
+in
+{ self, ... }@args:
+(base (args // { jitSupport = false; })).overrideAttrs (prev: {
+  pname = "postgresql-neon";
+  src = self.fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "postgres";
+    rev = neonRev;
+    hash = "sha256-/IjOnB8PUYpwqTmPPXhihSulIZsUf7uBx8HXSIlArM0=";
+  };
+  doInstallCheck = false;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06c2f88e70c7..3b87f0f0858b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7584,6 +7584,11 @@ with pkgs;
     postgresql_19
     ;
 
+  postgresql_14_neon = import ../servers/sql/postgresql/14_neon.nix { self = pkgs; };
+  postgresql_15_neon = import ../servers/sql/postgresql/15_neon.nix { self = pkgs; };
+  postgresql_16_neon = import ../servers/sql/postgresql/16_neon.nix { self = pkgs; };
+  postgresql_17_neon = import ../servers/sql/postgresql/17_neon.nix { self = pkgs; };
+
   inherit (postgresqlJitVersions)
     postgresql_14_jit
     postgresql_15_jit
