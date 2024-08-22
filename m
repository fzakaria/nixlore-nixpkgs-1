From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitaly: embed bundled git binaries
Date: Thu, 22 Aug 2024 12:04:23 +0000
Message-ID: <336525.patch.1948759a53c4@nixpkgs.nixlore.dev>
In-Reply-To: <336525@nixpkgs.nixlore.dev>
References: <336525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336525/commits/1948759a53c4472e2917189151adfaabe9b2a144
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.com/gitlab-org/gitaly/-/merge_requests/7035 for more
info.
---
 .../version-management/gitlab/gitaly/default.nix     | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 9c6a1c46bf7f..7d97100db165 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -45,11 +45,21 @@ buildGoModule ({
 
   preConfigure = ''
     mkdir -p _build/bin
-    cp -r ${auxBins}/bin/* _build/bin
+
+    pushd _build/bin
+    cp -r ${auxBins}/bin/* .
+    cp -r ${git}/bin/* .
+
+    # git binary names are expected to start with "gitaly-"
+    # https://gitlab.com/gitlab-org/gitaly/-/merge_requests/7035
+    for file in git-*; do mv "$file" "gitaly-$file"; done
+    popd
   '';
 
   outputs = [ "out" ];
 
+  buildInputs = [ git ];
+
   passthru = {
     inherit git;
   };
