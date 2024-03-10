From: "Phileas Lebada" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix failing Skopeo dockerTools.pullImage when /run/containers is not world readable
Date: Sun, 10 Mar 2024 22:41:39 +0000
Message-ID: <294849.patch.83a89e99bf67@nixpkgs.nixlore.dev>
In-Reply-To: <294849@nixpkgs.nixlore.dev>
References: <294849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294849/commits/83a89e99bf672dea303824245a005099c2a5e8f4
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 0583f522bda3..cb9f474cf9d2 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1227,6 +1227,9 @@ rec {
           TMP = sandboxBuildDir;
           TEMP = sandboxBuildDir;
 
+          # https://discourse.nixos.org/t/building-docker-image-in-github-actions-leads-to-skopeo-related-issues/40636/4
+          XDG_RUNTIME_DIR = sandboxBuildDir;
+
           # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1015-L1019
           PWD = sandboxBuildDir;
 
