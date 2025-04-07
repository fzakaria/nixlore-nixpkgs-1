From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gce-images: drop
Date: Mon, 07 Apr 2025 09:27:53 +0000
Message-ID: <396780.patch.8bdc44ec9ac4@nixpkgs.nixlore.dev>
In-Reply-To: <396780@nixpkgs.nixlore.dev>
References: <396780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396780/commits/8bdc44ec9ac45661b64ab82ecde1da49e552782f
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hopefully out-dated, "latest" release points to 20.09 and no
in-tree usage could be found. Feel free to update and re-introduce if
needed.
---
 nixos/modules/virtualisation/gce-images.nix | 20 --------------------
 1 file changed, 20 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/gce-images.nix

diff --git a/nixos/modules/virtualisation/gce-images.nix b/nixos/modules/virtualisation/gce-images.nix
deleted file mode 100644
index 79631ed025df..000000000000
--- a/nixos/modules/virtualisation/gce-images.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-let
-  self = {
-    "14.12" = "gs://nixos-cloud-images/nixos-14.12.471.1f09b77-x86_64-linux.raw.tar.gz";
-    "15.09" = "gs://nixos-cloud-images/nixos-15.09.425.7870f20-x86_64-linux.raw.tar.gz";
-    "16.03" = "gs://nixos-cloud-images/nixos-image-16.03.847.8688c17-x86_64-linux.raw.tar.gz";
-    "17.03" = "gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz";
-    "18.03" = "gs://nixos-cloud-images/nixos-image-18.03.132536.fdb5ba4cdf9-x86_64-linux.raw.tar.gz";
-    "18.09" = "gs://nixos-cloud-images/nixos-image-18.09.1228.a4c4cbb613c-x86_64-linux.raw.tar.gz";
-
-    # This format will be handled by the upcoming NixOPS 2.0 release.
-    # The old images based on a GS object are deprecated.
-    "20.09" = {
-      project = "nixos-cloud";
-      name = "nixos-image-20-09-3531-3858fbc08e6-x86-64-linux";
-    };
-
-    latest = self."20.09";
-  };
-in
-self
