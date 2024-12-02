From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] wasabibackend: only install main executable
Date: Mon, 02 Dec 2024 21:51:44 +0000
Message-ID: <361232.patch.11d1ab6321dd@nixpkgs.nixlore.dev>
In-Reply-To: <361232@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232/commits/11d1ab6321ddf54bebb1720a787a3128d7343afb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabibackend/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
index 97dd4a911c77..c5f29fed327b 100644
--- a/pkgs/by-name/wa/wasabibackend/package.nix
+++ b/pkgs/by-name/wa/wasabibackend/package.nix
@@ -36,6 +36,8 @@ buildDotnetModule rec {
     zlib
   ];
 
+  executables = [ "WalletWasabi.Backend" ];
+
   postFixup = ''
     mv $out/bin/WalletWasabi.Backend $out/bin/WasabiBackend
   '';
