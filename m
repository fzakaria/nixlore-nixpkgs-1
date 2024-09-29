From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11: symlink libglxserver_nvidia.so
Date: Sun, 29 Sep 2024 15:58:43 +0000
Message-ID: <345316.patch.10f9466add29@nixpkgs.nixlore.dev>
In-Reply-To: <345316@nixpkgs.nixlore.dev>
References: <345316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345316/commits/10f9466add29432b2d6cc8a7c8d1232236a50a63
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 79dd6c1e8c55..00f38b0a3042 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -207,6 +207,11 @@ installPhase() {
           ln -s "$soname" "$libdir/$unversioned"
         fi
       fi
+
+      # FIXME: libglxserver_nvidia does not have a soname, but must still be symlinked
+      if [[ "$unversioned" == "libglxserver_nvidia.so" ]]; then
+        ln -s "$libbase" "$libdir/$unversioned"
+      fi
     done
 
     if [ -n "$bin" ]; then
