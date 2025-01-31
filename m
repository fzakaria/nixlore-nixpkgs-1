From: "kyle" <kyle@nocturnalnerd.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailrise: init at 1.4.0
Date: Fri, 31 Jan 2025 21:56:44 +0000
Message-ID: <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
In-Reply-To: <378359@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359/commits/e00db38290d3119366df9f859a3fe5dd371fd501
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../python-modules/mailrise/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/mailrise/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12acd1644d27..fb7a50efeb7b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12464,6 +12464,12 @@
     githubId = 787421;
     name = "Kevin Quick";
   };
+  kr-nn = {
+    name = "Kyle Robinson";
+    email = "kyle@nocturnalnerd.xyz";
+    github = "kr-nn";
+    githubId = 84939608;
+  };
   kraanzu = {
     name = "Murli Tawari";
     email = "kraanzu@gmail.com";
diff --git a/pkgs/development/python-modules/mailrise/default.nix b/pkgs/development/python-modules/mailrise/default.nix
new file mode 100644
index 000000000000..c2694b1dcdd2
--- /dev/null
+++ b/pkgs/development/python-modules/mailrise/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  apprise,
+  aiosmtpd,
+  pyaml,
+}:
+buildPythonPackage rec {
+  pname = "mailrise";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "YoRyan";
+    repo = "mailrise";
+    tag = version;
+    hash = "sha256-QgeGDQeSsfvopgBgQQsWrx036SX1FhE67LI8M8rJM/Q=";
+  };
+
+  dependencies = [
+    apprise
+    aiosmtpd
+    pyaml
+  ];
+
+  meta = {
+    description = "SMTP gateway for Apprise notifications";
+    homepage = "https://github.com/YoRyan/mailrise";
+    changelog = "https://github.com/YoRyan/mailrise/blob/main/CHANGELOG.rst";
+    maintainers = with meta.maintainers; [ kr-nn ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dcf414795ba..77e99668c3cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7851,6 +7851,8 @@ self: super: with self; {
 
   mailmanclient = callPackage ../development/python-modules/mailmanclient { };
 
+  mailrise = callPackage ../development/python-modules/mailrise { };
+
   rtfde = callPackage ../development/python-modules/rtfde { };
 
   rtfunicode = callPackage ../development/python-modules/rtfunicode { };
