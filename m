From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Prefer Bash here string over echo.
Date: Sat, 02 Nov 2024 10:32:10 +0000
Message-ID: <353081.patch.ad75b9f17be4@nixpkgs.nixlore.dev>
In-Reply-To: <353081@nixpkgs.nixlore.dev>
References: <353081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353081/commits/ad75b9f17be47edf47646b058d84174bad06c0d3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 2cf63c0c7073..2dfd897394a2 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -86,7 +86,7 @@ rec {
     } (if multidoc then ''
       jq -c '.[]' < "$valuePath" | while IFS= read -r line; do
         echo "---"
-        echo "$line" | json2yaml
+        json2yaml <<< "$line"
       done > "$out"
     '' else ''
       json2yaml "$valuePath" "$out"
