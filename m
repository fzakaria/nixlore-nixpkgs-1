From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: ignore packages with incompatible platforms in all-terminfo test
Date: Tue, 27 May 2025 07:11:44 +0000
Message-ID: <411317.patch.b7f21582d0a6@nixpkgs.nixlore.dev>
In-Reply-To: <411317@nixpkgs.nixlore.dev>
References: <411317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411317/commits/b7f21582d0a63a7e477772e2d7e267acdac89f06
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-terminfo.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/all-terminfo.nix b/nixos/tests/all-terminfo.nix
index 4b547ee47d2c..dad52834cb8b 100644
--- a/nixos/tests/all-terminfo.nix
+++ b/nixos/tests/all-terminfo.nix
@@ -22,7 +22,8 @@
         && lib.isDerivation o.value
         && o.value ? outputs
         && builtins.elem "terminfo" o.value.outputs
-        && !o.value.meta.broken;
+        && !o.value.meta.broken
+        && lib.meta.availableOn pkgs.stdenv.hostPlatform o.value;
       terminfos = lib.filterAttrs infoFilter pkgs;
       excludedTerminfos = lib.filterAttrs (
         _: drv: !(builtins.elem drv.terminfo config.environment.systemPackages)
