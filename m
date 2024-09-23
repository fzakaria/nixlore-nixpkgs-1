From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerd rootless: include patch to read /etc/cdi and /var/run/cdi
Date: Mon, 23 Sep 2024 17:00:17 +0000
Message-ID: <344005.patch.9c7e53f9f557@nixpkgs.nixlore.dev>
In-Reply-To: <344005@nixpkgs.nixlore.dev>
References: <344005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344005/commits/9c7e53f9f5579020ffdb456af5f0b6fcf1f338ce
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 9ce338dca7b5..7fd9c2cb2a2c 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -118,6 +118,15 @@ rec {
           url = "https://github.com/moby/moby/pull/45534/commits/c8930105bc9fc3c1a8a90886c23535cc6c41e130.patch";
           hash = "sha256-nyGLxFrJaD0TrDqsAwOD6Iph0aHcFH9sABj1Fy74sec=";
         })
+      ] ++ lib.optionals (lib.versionAtLeast version "25") [
+        # This patch fixes Dockerd rootless so that it's able to read
+        # /etc/cdi and /var/run/cdi specs. More information at:
+        # https://github.com/moby/moby/pull/48541
+        (fetchpatch {
+          name = "dockerd-rootless-make-etc-var-run-cdi-available.patch";
+          url = "https://github.com/moby/moby/pull/48541.patch";
+          hash = "sha256-bDbNeNGR5zSVJvJEz1fgehx9J0EHq/I5n/xyctaeQSE=";
+        })
       ];
 
       postPatch = ''
