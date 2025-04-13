From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: provide explicit tmpfiles.d directory
Date: Sun, 13 Apr 2025 12:46:16 +0000
Message-ID: <398347.patch.e31efbe4ae27@nixpkgs.nixlore.dev>
In-Reply-To: <398347@nixpkgs.nixlore.dev>
References: <398347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398347/commits/e31efbe4ae27410f380bd1c927231267f8c24e23
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 3e2b74a4d588..8ba13330dfe1 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
     [
       "--with-crypto_backend=openssl"
       "--disable-ssh-token"
+      "--with-tmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
     ]
     ++ lib.optionals (!rebuildMan) [
       "--disable-asciidoc"
