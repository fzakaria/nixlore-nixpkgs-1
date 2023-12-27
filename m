From: "Orhan \"aib\" Kavrakoglu" <aibok42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ociTools: Fix invalid cgroup mount option
Date: Wed, 27 Dec 2023 18:46:57 +0000
Message-ID: <277154.patch.a8c6febd155c@nixpkgs.nixlore.dev>
In-Reply-To: <277154@nixpkgs.nixlore.dev>
References: <277154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277154/commits/a8c6febd155c0e39fb64cce4ff5c78adb995e09d
X-GitHub-Login: aib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 18b238033ffd..67e081522d64 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -42,7 +42,7 @@
       "/sys/fs/cgroup" = {
         type = "cgroup";
         source = "cgroup";
-        options = [ "nosuid" "noexec" "nodev" "realatime" "ro" ];
+        options = [ "nosuid" "noexec" "nodev" "relatime" "ro" ];
       };
     };
     config = writeText "config.json" (builtins.toJSON {
