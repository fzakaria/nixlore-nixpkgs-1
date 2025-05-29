From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ithc: mark broken for kernels >= 6.10
Date: Thu, 29 May 2025 07:56:26 +0000
Message-ID: <411998.patch.3ae3f4c5a061@nixpkgs.nixlore.dev>
In-Reply-To: <411998@nixpkgs.nixlore.dev>
References: <411998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411998/commits/3ae3f4c5a0617ee0be26895cb88b21abac66dac3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream in https://github.com/quo/ithc-linux/pull/30

However, according to their README, the driver is included in the Linux
Surface kernel already, see [1].
That may call into question the need to keep it in Nixpkgs long term,
specially when NixOS/nixos-hardware[2] already uses those patches

----
[1]: https://github.com/quo/ithc-linux/commit/0b8b45d
[2]: https://github.com/NixOS/nixos-hardware/tree/master/microsoft/surface)

(cherry picked from commit 7fd92eb829ad6266ea296db6c3bba35f9a7a31cc)
---
 pkgs/os-specific/linux/ithc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
index 9f721bfae939..e9dce7825361 100644
--- a/pkgs/os-specific/linux/ithc/default.nix
+++ b/pkgs/os-specific/linux/ithc/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     license = licenses.publicDomain;
     maintainers = with maintainers; [ aacebedo ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "5.9";
+    broken = kernel.kernelOlder "5.9" || kernel.kernelAtLeast "6.10";
   };
 }
