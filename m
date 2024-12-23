From: "James Taranto" <taranto.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigquery-emulator: don't reference pname in fetchFromGitHub
Date: Mon, 23 Dec 2024 11:52:32 +0000
Message-ID: <367622.patch.c20c01c319a2@nixpkgs.nixlore.dev>
In-Reply-To: <367622@nixpkgs.nixlore.dev>
References: <367622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367622/commits/c20c01c319a26217823919dd1ea8cebe67eac668
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigquery-emulator/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
index 0425cd5af5dd..ef5089102a13 100644
--- a/pkgs/by-name/bi/bigquery-emulator/package.nix
+++ b/pkgs/by-name/bi/bigquery-emulator/package.nix
@@ -14,20 +14,23 @@ buildGoModule.override
   }
   {
     name = pname;
+
     src = fetchFromGitHub {
       owner = "goccy";
-      repo = pname;
+      repo = "bigquery-emulator";
       rev = "refs/tags/v${version}";
       hash = "sha256-iAVbxbm1G7FIWTB5g6Ff8h2dZjZssONA2MOCGuvK180=";
     };
 
     vendorHash = "sha256-TQlsivudutyPFW+3HHX7rYuoB5wafmDTAO1TElO/8pc=";
+
     postPatch = ''
       # main module does not contain package
       rm -r internal/cmd/generator
     '';
 
     ldflags = [ "-s -w -X main.version=${version} -X main.revision=v${version}" ];
+
     doCheck = false;
 
     meta = with lib; {
