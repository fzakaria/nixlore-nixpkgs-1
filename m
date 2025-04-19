From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: patch out advertisement in --help message
Date: Sat, 19 Apr 2025 21:41:31 +0000
Message-ID: <400183.patch.4638bb7665b6@nixpkgs.nixlore.dev>
In-Reply-To: <400183@nixpkgs.nixlore.dev>
References: <400183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400183/commits/4638bb7665b6b1bf82f1372eed735e42bee240aa
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-cli/package.nix     |  2 ++
 pkgs/by-name/bi/bitwarden-cli/remove-ad.patch | 16 ++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitwarden-cli/remove-ad.patch

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index ad427a5625a8..3a85def7a518 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -22,6 +22,8 @@ buildNpmPackage rec {
     hash = "sha256-SFwDyff3BHx0QKQZbhESUvjPT906/HGxGr1bA0PAvTQ=";
   };
 
+  patches = [ ./remove-ad.patch ];
+
   postPatch = ''
     # remove code under unfree license
     rm -r bitwarden_license
diff --git a/pkgs/by-name/bi/bitwarden-cli/remove-ad.patch b/pkgs/by-name/bi/bitwarden-cli/remove-ad.patch
new file mode 100644
index 000000000000..3a0e3a3a4ac6
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-cli/remove-ad.patch
@@ -0,0 +1,16 @@
+diff --git i/apps/cli/src/program.ts w/apps/cli/src/program.ts
+index c6b79c7dff..139ebf0323 100644
+--- i/apps/cli/src/program.ts
++++ w/apps/cli/src/program.ts
+@@ -74,11 +74,6 @@ export class Program extends BaseProgram {
+     });
+ 
+     program.on("--help", () => {
+-      writeLn(
+-        chalk.yellowBright(
+-          "\n  Tip: Managing and retrieving secrets for dev environments is easier with Bitwarden Secrets Manager. Learn more under https://bitwarden.com/products/secrets-manager/",
+-        ),
+-      );
+       writeLn("\n  Examples:");
+       writeLn("");
+       writeLn("    bw login");
