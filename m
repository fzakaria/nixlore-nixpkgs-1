From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.nvidiaPackages.*: don't package unused openssl 1.1 compat library
Date: Sun, 25 Aug 2024 16:32:21 +0000
Message-ID: <337289.patch.8b52dae3ec3e@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289/commits/8b52dae3ec3e506df0b5b053e6fadc24f3b18298
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #273064
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 06303d0337fd..61ea120772b4 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -81,6 +81,9 @@ installPhase() {
         mkdir $i/lib/vdpau
         mv $i/lib/libvdpau* $i/lib/vdpau
 
+        # Compatibility with openssl 1.1, unused
+        rm -f $i/lib/libnvidia-pkcs11.so*
+
         # Install ICDs, make absolute paths.
         # Be careful not to modify any original files because this runs twice.
 
