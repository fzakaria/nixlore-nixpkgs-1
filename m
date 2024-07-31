From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] forgejo-lts: init at 7.0.6
Date: Wed, 31 Jul 2024 02:13:24 +0000
Message-ID: <331187.patch.aee3533fbc21@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187/commits/aee3533fbc21e616114bd36d589eb45eab558ada
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgejo-lts was previously called forgejo.
forgejo now follows the non-lts releases.

https://codeberg.org/forgejo/forgejo/releases/tag/v7.0.6
---
 pkgs/by-name/fo/forgejo/lts.nix | 7 +++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/fo/forgejo/lts.nix

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
new file mode 100644
index 000000000000..5244a3bcd82e
--- /dev/null
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -0,0 +1,7 @@
+import ./generic.nix {
+  version = "7.0.6";
+  hash = "sha256-Y8H85HMKnzNSXnrLOxhzOBSfedivGvcQ3MOAp31Kvno=";
+  npmDepsHash = "sha256-OqtYRjftwGxgW1JgMxyWd+9DndpEkd3LdQHSECc40yU=";
+  vendorHash = "sha256-hfbNyCQMQzDzJxFc2MPAR4+v/qNcnORiQNbwbbIA4Nw=";
+  lts = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff116702190..560b92df8e24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2193,6 +2193,8 @@ with pkgs;
 
   diff-so-fancy = callPackage ../applications/version-management/diff-so-fancy { };
 
+  forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
+
   gex = callPackage ../applications/version-management/gex {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
