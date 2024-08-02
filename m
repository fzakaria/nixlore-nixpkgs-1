From: "foehammer127" <foehammer@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpodder2go: init at 0.2.0
Date: Fri, 02 Aug 2024 02:36:09 +0000
Message-ID: <331658.patch.a5845757c03a@nixpkgs.nixlore.dev>
In-Reply-To: <331658@nixpkgs.nixlore.dev>
References: <331658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331658/commits/a5845757c03a8372909b377fd09076bb0db3218d
X-GitHub-Login: lorenzogood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package allows users to easily manage and sync their podcast
subscriptions between devices.
---
 pkgs/by-name/gp/gpodder2go/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpodder2go/package.nix

diff --git a/pkgs/by-name/gp/gpodder2go/package.nix b/pkgs/by-name/gp/gpodder2go/package.nix
new file mode 100644
index 000000000000..e5533f602d17
--- /dev/null
+++ b/pkgs/by-name/gp/gpodder2go/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  pname = "gpodder2go";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "oxtyped";
+    repo = "gpodder2go";
+    rev = "v${version}";
+    hash = "sha256-DLUVANrePlnzEGmyjmrtQbus8zjPytBJUIg2MSqD8go=";
+  };
+
+  # Skip checks due to reliance on an external database.
+  doCheck = false;
+
+  vendorHash = "sha256-7VkpRyoqWFfZODrNq5YjgHFKM3/7u/4G5b/930aoqyA=";
+
+  CGO_ENABLED = 0;
+
+  meta = with lib; {
+    description = "Single Binary Podcast Subscription Management";
+    homepage = "https://github.com/oxtyped/gpodder2go";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ foehammer ];
+    mainProgram = "gpodder2go";
+  };
+}
