From: "Brian Li" <me@brian14708.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: fix python error
Date: Wed, 02 Apr 2025 03:29:10 +0000
Message-ID: <395366.patch.6ee754ea1428@nixpkgs.nixlore.dev>
In-Reply-To: <395366@nixpkgs.nixlore.dev>
References: <395366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395366/commits/6ee754ea142851d849e070a555adc1bf5fbd8ab1
X-GitHub-Login: brian14708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2abb8a327f4..6a12c0b9353f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2235,7 +2235,7 @@ with pkgs;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
 
-  cloud-init = python3.pkgs.callPackage ../tools/virtualization/cloud-init { inherit systemd; };
+  cloud-init = callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
   cloudflared = callPackage ../applications/networking/cloudflared {
     # https://github.com/cloudflare/cloudflared/issues/1151#issuecomment-1888819250
