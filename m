From: "1sixth" <1sixth@shinta.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/mpv: adapt to the new mpv wrapper
Date: Sun, 09 Jun 2024 17:28:23 +0000
Message-ID: <318588.patch.f862ae2e3137@nixpkgs.nixlore.dev>
In-Reply-To: <318588@nixpkgs.nixlore.dev>
References: <318588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318588/commits/f862ae2e3137702ca3df7c1cea80f28431df492f
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/mpv.nix b/nixos/tests/mpv.nix
index 32a81cbe2495..c2e151c22476 100644
--- a/nixos/tests/mpv.nix
+++ b/nixos/tests/mpv.nix
@@ -12,7 +12,7 @@ in
     {
       environment.systemPackages = [
         pkgs.curl
-        (pkgs.wrapMpv pkgs.mpv-unwrapped {
+        (pkgs.mpv.override {
           scripts = [ pkgs.mpvScripts.simple-mpv-webui ];
         })
       ];
