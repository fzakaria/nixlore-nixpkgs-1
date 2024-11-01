From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekscript: mark as broken
Date: Fri, 01 Nov 2024 06:36:43 +0000
Message-ID: <352796.patch.839921d80508@nixpkgs.nixlore.dev>
In-Reply-To: <352796@nixpkgs.nixlore.dev>
References: <352796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352796/commits/839921d80508e30fac0da15a803ade758a0595fa
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zeekscript/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/zeekscript/default.nix b/pkgs/tools/security/zeekscript/default.nix
index 7c652476e79a..9cca3fdaac51 100644
--- a/pkgs/tools/security/zeekscript/default.nix
+++ b/pkgs/tools/security/zeekscript/default.nix
@@ -36,5 +36,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/zeek/zeekscript/blob/v${version}/CHANGES";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab tobim ];
+    # Incompatible with tree-sitter > 0.21.
+    broken = true;
   };
 }
