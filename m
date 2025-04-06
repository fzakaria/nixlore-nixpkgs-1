From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-output-monitor: Add formatting to update script
Date: Sun, 06 Apr 2025 22:39:56 +0000
Message-ID: <396673.patch.c475fcd18645@nixpkgs.nixlore.dev>
In-Reply-To: <396673@nixpkgs.nixlore.dev>
References: <396673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396673/commits/c475fcd18645fdc578779f1c6c9c52306102583f
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-output-monitor/update.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nix-output-monitor/update.sh b/pkgs/by-name/ni/nix-output-monitor/update.sh
index a83043df66ee..71f4e2634fd7 100755
--- a/pkgs/by-name/ni/nix-output-monitor/update.sh
+++ b/pkgs/by-name/ni/nix-output-monitor/update.sh
@@ -27,4 +27,6 @@ cabal2nix \
   "https://code.maralorn.de/maralorn/nix-output-monitor/archive/${new_version}.tar.gz" \
   >> "$derivation_file"
 
+nixfmt "$derivation_file"
+
 echo "Finished."
