From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket_7_9: mark insecure
Date: Mon, 09 Dec 2024 07:35:10 +0000
Message-ID: <363487.patch.a553e001b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <363487@nixpkgs.nixlore.dev>
References: <363487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363487/commits/a553e001b6f7ce5add795e76dbee55d5e0a9802e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/racket_7_9.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/racket/racket_7_9.nix b/pkgs/development/interpreters/racket/racket_7_9.nix
index c82d232e11a4..de4af5d28d23 100644
--- a/pkgs/development/interpreters/racket/racket_7_9.nix
+++ b/pkgs/development/interpreters/racket/racket_7_9.nix
@@ -146,5 +146,6 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
     ];
     broken = stdenv.hostPlatform.isDarwin; # No support yet for setting FFI lookup path
+    knownVulnerabilities = [ "CVE-2021-32773" ];
   };
 }
