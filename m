From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: mark with known vulnerabilities
Date: Mon, 16 Oct 2023 00:02:52 +0000
Message-ID: <261298.patch.71a852f0f80c@nixpkgs.nixlore.dev>
In-Reply-To: <261298@nixpkgs.nixlore.dev>
References: <261298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261298/commits/71a852f0f80cc2537fab9dd9ea90f53a6853f26a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://megamansec.github.io/Squid-Security-Audit/

It does not look like the vulnerabilities are going to be fixed anytime
soon.

(cherry picked from commit 761d125ae2cd0341183de99af31d3f38c41e9754)
---
 pkgs/servers/squid/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 26fe887cb774..67c1fb135450 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ raskin ];
+    knownVulnerabilities = [ "Squid has multiple unresolved security vulnerabilities, for more information see https://megamansec.github.io/Squid-Security-Audit/" ];
   };
 }
