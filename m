From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] secrets-extractor: refactor
Date: Thu, 19 Dec 2024 15:16:28 +0000
Message-ID: <366570.patch.ca15eff45e3c@nixpkgs.nixlore.dev>
In-Reply-To: <366570@nixpkgs.nixlore.dev>
References: <366570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366570/commits/ca15eff45e3cc740592889722e5ef565ac91e422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secrets-extractor/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/secrets-extractor/package.nix b/pkgs/by-name/se/secrets-extractor/package.nix
index 4a6f8d6ecc76..3e9679020477 100644
--- a/pkgs/by-name/se/secrets-extractor/package.nix
+++ b/pkgs/by-name/se/secrets-extractor/package.nix
@@ -12,21 +12,19 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "Xenios91";
     repo = "Secrets-Extractor";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-xtxhatxNK9bRnT1R/5BJkTcubO58sg5ssrziLYvw6mQ=";
   };
 
   vendorHash = "sha256-1NfeFw8v6F00CZe8a3qdk/TrUBNi2wr9PvwIsZzkDSk=";
 
-  buildInputs = [
-    libpcap
-  ];
+  buildInputs = [ libpcap ];
 
   meta = with lib; {
     description = "Tool to check packets for secrets";
     homepage = "https://github.com/Xenios91/Secrets-Extractor";
     # https://github.com/Xenios91/Secrets-Extractor/issues/1
-    license = with licenses; [ unfree ];
+    license = licenses.unfree;
     maintainers = with maintainers; [ fab ];
   };
 }
