From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: allow madvise syscall
Date: Thu, 18 Jan 2024 13:29:59 +0000
Message-ID: <281777.patch.3085cc694109@nixpkgs.nixlore.dev>
In-Reply-To: <281777@nixpkgs.nixlore.dev>
References: <281777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281777/commits/3085cc694109b52cb35bfce2a67c6183686b6d13
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports this commit from v10.x:
<https://github.com/NetworkConfiguration/dhcpcd/commit/ac400150d44d2e8c10badd2ce0255ab14cd16f41>

Fixes dhcpcd crashing with SIGSYS on scudo memory allocator.
---
 pkgs/tools/networking/dhcpcd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index 40cfa4077227..2a5807e25efb 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/NetworkConfiguration/dhcpcd/commit/38befd4e867583002b96ec39df733585d74c4ff5.patch";
       hash = "sha256-nS2zmLuQBYhLfoPp0DOwxF803Hh32EE4OUKGBTTukE0=";
     })
+    # allow madvise syscall (required by scudo memory allocator)
+    (fetchpatch {
+      url = "https://github.com/NetworkConfiguration/dhcpcd/commit/ac400150d44d2e8c10badd2ce0255ab14cd16f41.patch";
+      hash = "sha256-1XeyxIoQTOQjixtM+xUjpgPH6IHRfs5wUMwt6IKQwXg=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config ];
