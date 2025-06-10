From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] proxmox-backup-client: avoid `git` as buildInput
Date: Tue, 10 Jun 2025 20:23:33 +0000
Message-ID: <415684.patch.2dc044b8f829@nixpkgs.nixlore.dev>
In-Reply-To: <415684@nixpkgs.nixlore.dev>
References: <415684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415684/commits/2dc044b8f82912b85c0ae25a9f41042a5f64a2ed
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build script of the `pbs-buildcfg` crate either uses `REPOID` from
the environment or runs `git rev-parse HEAD`. The latter case results in
an empty string anyway, so just fast-track it.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pr/proxmox-backup-client/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxmox-backup-client/package.nix b/pkgs/by-name/pr/proxmox-backup-client/package.nix
index 8350bd9f1684..9ac5e32ae4f4 100644
--- a/pkgs/by-name/pr/proxmox-backup-client/package.nix
+++ b/pkgs/by-name/pr/proxmox-backup-client/package.nix
@@ -10,7 +10,6 @@
   libuuid,
   acl,
   libxcrypt,
-  git,
   installShellFiles,
   sphinx,
   systemd,
@@ -149,8 +148,10 @@ rustPlatform.buildRustPackage {
 
   doCheck = false;
 
+  # pbs-buildcfg requires this set, would be the git commit id
+  REPOID = "";
+
   nativeBuildInputs = [
-    git
     pkg-config
     pkgconf
     rustPlatform.bindgenHook
