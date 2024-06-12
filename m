From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-conduit: mark vulnerable
Date: Wed, 12 Jun 2024 20:22:16 +0000
Message-ID: <319376.patch.d442bc13619f@nixpkgs.nixlore.dev>
In-Reply-To: <319376@nixpkgs.nixlore.dev>
References: <319376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319376/commits/d442bc13619f681b3e517f6b3f5b41a92fc36de0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-conduit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
index cc162e6373d6..1523962a9449 100644
--- a/pkgs/servers/matrix-conduit/default.nix
+++ b/pkgs/servers/matrix-conduit/default.nix
@@ -68,5 +68,8 @@ rustPlatform.buildRustPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ pstn piegames pimeys ];
     mainProgram = "conduit";
+    knownVulnerabilities = [
+      "Severe security issue fixed in conduit 0.8.0, check https://conduit.rs/changelog/ for further information"
+    ];
   };
 }
