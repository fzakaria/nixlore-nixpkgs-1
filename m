From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sbom4files: init at 0.4.5
Date: Fri, 31 Jan 2025 08:41:31 +0000
Message-ID: <378227.patch.c9b06bac4233@nixpkgs.nixlore.dev>
In-Reply-To: <378227@nixpkgs.nixlore.dev>
References: <378227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378227/commits/c9b06bac4233b31c789edf361fdcd09552d77361
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom4files/package.nix | 7 +++++++
 pkgs/top-level/python-packages.nix     | 2 ++
 2 files changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbom4files/package.nix

diff --git a/pkgs/by-name/sb/sbom4files/package.nix b/pkgs/by-name/sb/sbom4files/package.nix
new file mode 100644
index 000000000000..e02ab1880926
--- /dev/null
+++ b/pkgs/by-name/sb/sbom4files/package.nix
@@ -0,0 +1,7 @@
+{
+  python3Packages,
+}:
+
+(python3Packages.toPythonApplication python3Packages.sbom4files).overrideAttrs (previousAttrs: {
+  meta.mainProgram = "sbom4files";
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cc8a2af2cf2..7c59d2e396ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14512,6 +14512,8 @@ self: super: with self; {
 
   sbom2dot = callPackage ../development/python-modules/sbom2dot { };
 
+  sbom4files = callPackage ../development/python-modules/sbom4files { };
+
   scalene = callPackage ../development/python-modules/scalene { };
 
   scales = callPackage ../development/python-modules/scales { };
