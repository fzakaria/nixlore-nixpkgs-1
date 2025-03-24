From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/hocon: fix type for `_includes`
Date: Mon, 24 Mar 2025 20:45:07 +0000
Message-ID: <392854.patch.d6041cc2ca1e@nixpkgs.nixlore.dev>
In-Reply-To: <392854@nixpkgs.nixlore.dev>
References: <392854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392854/commits/d6041cc2ca1e5e6afa5b251bca964f241e8bd051
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/hocon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
index 681aae9f3eae..4adeaa14fd7b 100644
--- a/pkgs/pkgs-lib/formats/hocon/default.nix
+++ b/pkgs/pkgs-lib/formats/hocon/default.nix
@@ -113,10 +113,13 @@ in
                 path
                 str
               ]);
+
+              includeType = addCheck attrs (x: (x._type or null) == "include");
             in
             (oneOf [
               atomType
-              (listOf atomType)
+              (addCheck (listOf atomType) (lib.all atomType.check))
+              (addCheck (listOf includeType) (lib.all includeType.check))
               (attrsOf type')
             ])
             // {
