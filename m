From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expressvpn: fix fhsenv version
Date: Sun, 08 Dec 2024 11:15:05 +0000
Message-ID: <363167.patch.ee2960706cf5@nixpkgs.nixlore.dev>
In-Reply-To: <363167@nixpkgs.nixlore.dev>
References: <363167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363167/commits/ee2960706cf5d8d1008d03b65ada6b54172449b8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressvpn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
index b1b925075a7e..d7f561525b0c 100644
--- a/pkgs/by-name/ex/expressvpn/package.nix
+++ b/pkgs/by-name/ex/expressvpn/package.nix
@@ -42,7 +42,7 @@ let
   };
 
   expressvpndFHS = buildFHSEnv {
-    name = "expressvpnd";
+    inherit pname version;
 
     # When connected, it directly creates/deletes resolv.conf to change the DNS entries.
     # Since it's running in an FHS environment, it has no effect on actual resolv.conf.
