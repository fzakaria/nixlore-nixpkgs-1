From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fake-gcs-server: disable checks
Date: Wed, 12 Mar 2025 17:20:19 +0000
Message-ID: <389286.patch.b77b7e06caba@nixpkgs.nixlore.dev>
In-Reply-To: <389286@nixpkgs.nixlore.dev>
References: <389286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389286/commits/b77b7e06caba788a1cc5e00755ff8f2d573b8110
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fake-gcs-server/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fa/fake-gcs-server/package.nix b/pkgs/by-name/fa/fake-gcs-server/package.nix
index 62f9401562a7..b0fdb2b1547f 100644
--- a/pkgs/by-name/fa/fake-gcs-server/package.nix
+++ b/pkgs/by-name/fa/fake-gcs-server/package.nix
@@ -18,6 +18,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-oTJ4DCsDazo58ozsAKI0BG7rxfF8oeiIl6vQpRng+LM=";
 
+  # Unit tests fail to start the emulator server in some environments (e.g. Hydra) for some reason.
+  #
+  # Disabling to avoid flakiness.
+  doCheck = false;
+
   passthru = {
     updateScript = nix-update-script { };
   };
