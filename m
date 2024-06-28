From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxptp: split outputs -> out, man
Date: Fri, 28 Jun 2024 22:12:00 +0000
Message-ID: <323250.patch.34c951329b6a@nixpkgs.nixlore.dev>
In-Reply-To: <323250@nixpkgs.nixlore.dev>
References: <323250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323250/commits/34c951329b6aaaddc6ad401d30c758f85d5a4d1b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/linuxptp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/linuxptp/default.nix b/pkgs/os-specific/linux/linuxptp/default.nix
index 1b35b195a383..c02297002fd9 100644
--- a/pkgs/os-specific/linux/linuxptp/default.nix
+++ b/pkgs/os-specific/linux/linuxptp/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-FFBbbmVPP74p/OkqNXXgynBS/NcuPoYs3OCof11NZOI=";
   };
 
+  outputs = [ "out" "man" ];
+
   postPatch = ''
     substituteInPlace incdefs.sh --replace \
        '/usr/include/linux/' "${linuxHeaders}/include/linux/"
