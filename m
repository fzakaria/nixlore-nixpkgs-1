From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Fix passthru.tests
Date: Wed, 21 May 2025 15:26:12 +0000
Message-ID: <409458.patch.7ebd7d9fc64c@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/7ebd7d9fc64c8a34970c036198acfbebf509558e
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
index ee1d5b738eab..7a5959b45902 100644
--- a/pkgs/by-name/wo/wordfence-cli/package.nix
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -61,8 +61,7 @@ let
             nativeBuildInputs = [ self ];
           }
           ''
-            out=$(wordfence --version)
-            echo "$out" | grep -F "PCRE Supported: Yes"
+            wordfence --version | grep -F "PCRE Supported: Yes"
             touch $out
           '';
 
@@ -72,8 +71,7 @@ let
             nativeBuildInputs = [ self ];
           }
           ''
-            out=$(wordfence --version)
-            echo "$out" | grep -F "Vectorscan Supported: Yes"
+            wordfence --version | grep -F "Vectorscan Supported: Yes"
             touch $out
           '';
     };
