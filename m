From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubihsm-shell: mark as broken on darwin
Date: Mon, 14 Oct 2024 09:51:20 +0000
Message-ID: <348493.patch.0e48c6f3c718@nixpkgs.nixlore.dev>
In-Reply-To: <348493@nixpkgs.nixlore.dev>
References: <348493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348493/commits/0e48c6f3c718f4a97d18e254e6c7b3cdfed36c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/yubihsm-shell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
index d9dea4c4fb9a..107053ca00a7 100644
--- a/pkgs/tools/security/yubihsm-shell/default.nix
+++ b/pkgs/tools/security/yubihsm-shell/default.nix
@@ -70,5 +70,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Yubico/yubihsm-shell";
     maintainers = with maintainers; [ matthewcroughan ];
     license = licenses.asl20;
+    platforms = platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
