From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] all-packages: Add documentation for apacheHttpdPackagesFor
Date: Sat, 31 May 2025 20:00:35 +0000
Message-ID: <412746.patch.70019aea0625@nixpkgs.nixlore.dev>
In-Reply-To: <412746@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746/commits/70019aea062583cafb9d7ea5044a21921406fb98
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..f0f1f81a5e1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10236,6 +10236,21 @@ with pkgs;
   apacheHttpd_2_4 = callPackage ../servers/http/apache-httpd/2.4.nix { };
   apacheHttpd = apacheHttpd_2_4;
 
+  /**
+    Create an attribute set of packages built for the specified apache-httpd package.
+    It contains apache-httpd modules such as `auth_mellon`, `ca`, and `crl`.
+
+    # Parameters (positional)
+
+    - `apacheHttpd`: The apache-httpd package to build packages for
+    - `self`: The scope to use when using `pkgs.newScope`. This should generally be the same value as `apacheHttpd`.
+
+    # Examples
+
+    ```nix
+    myApachePackages = apacheHttpdPackagesFor apacheHttpd apacheHttpd
+    ```
+  */
   apacheHttpdPackagesFor =
     apacheHttpd: self:
     let
