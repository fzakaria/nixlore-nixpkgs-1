From: "Imran Hossain" <hi@imranh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: mark as insecure (CVE-2023-5217)
Date: Sun, 22 Oct 2023 21:55:23 +0000
Message-ID: <262812.patch.5d7ca44a2ef1@nixpkgs.nixlore.dev>
In-Reply-To: <262812@nixpkgs.nixlore.dev>
References: <262812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262812/commits/5d7ca44a2ef1c2ae4083e097aba6a8fb0eba2ac8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zotero 6 is based on Firefox 60 and has not patched this vulnerability.
The next version is based on Firefox 102 (ESR) and has patched this, but
is is still in beta.

See also NixOS/nixpkgs#258048.

(cherry picked from commit 9438baa49d527dd7f748e90bdfea576cd1daa0db)
---
 pkgs/applications/office/zotero/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index 35178fd4a9a1..11b6355b4334 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -153,5 +153,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ i077 ];
+    knownVulnerabilities = [ "CVE-2023-5217" ];
   };
 }
