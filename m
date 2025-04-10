From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extlinux-conf-builder.sh: silence directory not found error
Date: Thu, 10 Apr 2025 17:50:43 +0000
Message-ID: <397762.patch.f68c42777929@nixpkgs.nixlore.dev>
In-Reply-To: <397762@nixpkgs.nixlore.dev>
References: <397762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397762/commits/f68c4277792999056b8b92deb2e671aec957cb65
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when building an image using `sdImage`, since there are no profiles
available yet.
---
 .../loader/generic-extlinux-compatible/extlinux-conf-builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 5601c30827d6..b461b2bfe8f5 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -143,7 +143,7 @@ if [ "$numGenerations" -gt 0 ]; then
     # Add up to $numGenerations generations of the system profile to the menu,
     # in reverse (most recent to least recent) order.
     for generation in $(
-            (cd /nix/var/nix/profiles && ls -d system-*-link) \
+            (test -d /nix/var/nix/profiles && cd /nix/var/nix/profiles && ls -d system-*-link) \
             | sed 's/system-\([0-9]\+\)-link/\1/' \
             | sort -n -r \
             | head -n $numGenerations); do
