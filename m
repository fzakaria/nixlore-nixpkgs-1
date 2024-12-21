From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrkd: drop
Date: Sat, 21 Dec 2024 12:58:27 +0000
Message-ID: <367096.patch.1af1272d05ff@nixpkgs.nixlore.dev>
In-Reply-To: <367096@nixpkgs.nixlore.dev>
References: <367096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367096/commits/1af1272d05ff10f9222545e144e453ee9faf0ad9
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mrkd is unmainated since 2021 and depends on a vulnerable dependency.
---
 pkgs/by-name/mr/mrkd/package.nix | 55 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/mr/mrkd/package.nix

diff --git a/pkgs/by-name/mr/mrkd/package.nix b/pkgs/by-name/mr/mrkd/package.nix
deleted file mode 100644
index 8193766f02f1..000000000000
--- a/pkgs/by-name/mr/mrkd/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # https://github.com/refi64/mrkd/pull/6
-      mistune = super.mistune.overridePythonAttrs (old: rec {
-        version = "0.8.4";
-        src = fetchPypi {
-          inherit (old) pname;
-          inherit version;
-          hash = "sha256-WaNCnbU8ULXGvMigf4hIywDX3IvbQxpKtBkg0gHUdW4=";
-        };
-        meta = old.meta // {
-          knownVulnerabilities = [
-            "CVE-2022-34749"
-          ];
-        };
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "mrkd";
-  version = "0.2.0";
-
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "456f8c1be99da268554b29c6b5383532e58119def5a65d85270bc6a0ecc26aaf";
-  };
-
-  propagatedBuildInputs = with python.pkgs; [
-    jinja2
-    mistune
-    pygments
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "mrkd" ];
-
-  meta = with lib; {
-    description = "Write man pages using Markdown, and convert them to Roff or HTML";
-    homepage = "https://github.com/refi64/mrkd";
-    license = licenses.bsd2;
-    mainProgram = "mrkd";
-    maintainers = with maintainers; [ prusnak ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4671edcddff1..ba070c77b424 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -843,6 +843,7 @@ mapAliases {
   mpd_clientlib = throw "'mpd_clientlib' has been renamed to/replaced by 'libmpdclient'"; # Converted to throw 2024-10-17
   mpdevil = plattenalbum; # Added 2024-05-22
   mpg321 = throw "'mpg321' has been removed due to it being unmaintained by upstream. Consider using mpg123 instead."; # Added 2024-05-10
+  mrkd = throw "'mrkd' has been removed as it is unmaintained since 2021"; # Added 2024-12-21
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
   mustache-tcl = tclPackages.mustache-tcl; # Added 2024-10-02
