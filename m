From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage2: ensure / is owned by root
Date: Tue, 18 Jun 2024 00:02:35 +0000
Message-ID: <320643.patch.63099dafdf18@nixpkgs.nixlore.dev>
In-Reply-To: <320643@nixpkgs.nixlore.dev>
References: <320643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320643/commits/63099dafdf18a2941b984a16cd35cf479cb9524c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #320638

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/system/boot/stage-2-init.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a89e3d817637..deb227be0859 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -140,6 +140,8 @@ if [ "${IN_NIXOS_SYSTEMD_STAGE1:-}" != true ]; then
     exec 1>&$logOutFd 2>&$logErrFd
     exec {logOutFd}>&- {logErrFd}>&-
 
+    # Ensure that / is owned by root
+    chown -f 0:0 /
 
     # Start systemd in a clean environment.
     echo "starting systemd..."
