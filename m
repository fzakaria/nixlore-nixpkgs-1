From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/programs/wayland/sway.nix
Date: Sat, 04 Nov 2023 00:40:22 +0000
Message-ID: <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358/commits/2744db60040b8ead6b0b22c6d31a6e24d915f778
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 nixos/modules/programs/wayland/sway.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index daa65dd29e41..f09f0fcb6741 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -46,8 +46,16 @@ in {
       add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
       privileges. This may improve latency and reduce stuttering, specially in
       high load scenarios.
+      
       Will break programs which depend on glibc's `UNSECURE_ENVVARS` set before launching sway
-      <https://codebrowser.dev/glibc/glibc/sysdeps/generic/unsecvars.h.html>'');
+      <https://codebrowser.dev/glibc/glibc/sysdeps/generic/unsecvars.h.html>, and
+      it is known to leak capabilities to other programs run inside Sway.
+      
+      As an alternative, you can set 
+      `security.pam.loginLimits = [{ domain = "@users"; item = "rtprio"; type = "-"; value = 1; }]`
+      in your config. This has none of the downsides described above, however any
+      program running under "users" group will have permission to request real-time
+      capabilities'');
 
     package = mkOption {
       type = with types; nullOr package;
