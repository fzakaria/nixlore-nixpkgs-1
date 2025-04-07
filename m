From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] centrifugo: add release note and assertion for compatibility
Date: Mon, 07 Apr 2025 13:37:07 +0000
Message-ID: <396824.patch.ffcc12d1924d@nixpkgs.nixlore.dev>
In-Reply-To: <396824@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824/commits/ffcc12d1924df723e46719deec4fa175d953b5d0
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md             | 2 ++
 nixos/modules/services/networking/centrifugo.nix | 8 ++++++++
 2 files changed, 10 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 6a6a797269c6..ddc57c62a89f 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -110,6 +110,8 @@
 
 - `pkgs.nextcloud28` has been removed since it's out of support upstream.
 
+- `centrifugo` was updated to v6, which uses a new config format. See [upstream documentation](https://centrifugal.dev/docs/getting-started/migration_v6) for migration.
+
 - `teleport` has been upgraded from major version 16 to major version 17.
   Refer to [upstream upgrade instructions](https://goteleport.com/docs/upgrading/overview/)
   and [release notes for v17](https://goteleport.com/docs/changelog/#1701-11152024).
diff --git a/nixos/modules/services/networking/centrifugo.nix b/nixos/modules/services/networking/centrifugo.nix
index 7b9a05069498..0f2a9f3e5f6a 100644
--- a/nixos/modules/services/networking/centrifugo.nix
+++ b/nixos/modules/services/networking/centrifugo.nix
@@ -65,6 +65,14 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          (lib.versionAtLeast cfg.package.version "6") -> (!(cfg.settings ? name) && !(cfg.settings ? port));
+        message = "`services.centrifugo.settings` is v5 config, must be compatible with centrifugo v6 config format";
+      }
+    ];
+
     systemd.services.centrifugo = {
       description = "Centrifugo messaging server";
       wantedBy = [ "multi-user.target" ];
