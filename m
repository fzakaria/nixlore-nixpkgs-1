From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litecoin{,d}: mark as vulnerable
Date: Mon, 25 Nov 2024 02:19:29 +0000
Message-ID: <358869.patch.85d240728e65@nixpkgs.nixlore.dev>
In-Reply-To: <358869@nixpkgs.nixlore.dev>
References: <358869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358869/commits/85d240728e6526ac73af870f0536b217c4bec629
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/litecoin/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/blockchains/litecoin/default.nix b/pkgs/applications/blockchains/litecoin/default.nix
index c8e3140eb5de..a906aa3e5bbb 100644
--- a/pkgs/applications/blockchains/litecoin/default.nix
+++ b/pkgs/applications/blockchains/litecoin/default.nix
@@ -70,5 +70,10 @@ mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.mit;
     maintainers = with maintainers; [ offline ];
+    knownVulnerabilities = [
+      "CVE-2023-33297"
+      "CVE-2024-35202"
+      "https://bitcoincore.org/en/2024/10/08/disclose-mutated-blocks-hindering-propagation/"
+    ];
   };
 }
