From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] Mark `nix-ld` as broken on 32 bit targets
Date: Fri, 19 Jan 2024 00:10:53 +0000
Message-ID: <281912.patch.a8e3d0d0413a@nixpkgs.nixlore.dev>
In-Reply-To: <281912@nixpkgs.nixlore.dev>
References: <281912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281912/commits/a8e3d0d0413a47705281085e50087f6a76f86f33
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/Mic92/nix-ld/issues/64

(cherry picked from commit 52a254611888327f4ce342e6cdd008d972f7cdb5)
---
 pkgs/os-specific/linux/nix-ld/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
index 84685e77aaea..5eebe6773147 100644
--- a/pkgs/os-specific/linux/nix-ld/default.nix
+++ b/pkgs/os-specific/linux/nix-ld/default.nix
@@ -52,5 +52,9 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ mic92 ];
     platforms = platforms.linux;
+
+    # 32 bit builds are broken due to a missing #define value:
+    # https://github.com/Mic92/nix-ld/issues/64
+    broken = stdenv.is32bit;
   };
 }
