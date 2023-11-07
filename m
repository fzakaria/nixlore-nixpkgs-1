From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.84.0 -> 1.84.1
Date: Tue, 07 Nov 2023 00:30:19 +0000
Message-ID: <265969.patch.27ede327b8eb@nixpkgs.nixlore.dev>
In-Reply-To: <265969@nixpkgs.nixlore.dev>
References: <265969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265969/commits/27ede327b8eb5a93d5e03e5651af0073ce5e0b61
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index baf26daefb56..4dc3a7e5a493 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -30,21 +30,21 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "01xw0dpwb4ih2xlpgc0yq48wqb5nmicz98srbgz01sbmyji8x1lf";
-    x86_64-darwin = "13i449px6pajb94ymvi6vwmm25vyyh4vjrb86yiq4dcx1plcrxfc";
-    aarch64-linux = "174zl811pv5rznxz3fh7bkwz9iini8lmb8xfjs4i14sym7sxw5x3";
-    aarch64-darwin = "05kjmhr3dwbj16k4ilc8nl6ckm21fyak6pr1zzdxywqb5qd7qwr8";
-    armv7l-linux = "0icc4cx5p5fxsi8cz3mxik4vnmrv2dvfzm220nl9p13bn1ri3f6s";
+    x86_64-linux = "1xcj2g3jkq1r356hbqz29wffjzaxac8nw0xl564gdpa3ydpn596l";
+    x86_64-darwin = "05dzq86aq1mjsa1xzaqlr8p889n3ynaap7j8rqv96rxwklp5pb4b";
+    aarch64-linux = "0ga3647h738rrcchkj48w50ppf4ffgkg9icia8yg9cnh1kc9hb1p";
+    aarch64-darwin = "0rl6dpghhs9sjcvv7as36lbiwb3c18pj6d3v95jk5gkkaiv8yd89";
+    armv7l-linux = "0zf3kjk542jkb1f4h9zlf66pj5fp8gin1v6va02h4rhi4m41v25x";
   }.${system} or throwSystem;
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.84.0";
+    version = "1.84.1";
     pname = "vscode" + lib.optionalString isInsiders "-insiders";
 
     # This is used for VS Code - Remote SSH test
-    rev = "d037ac076cee195194f93ce6fe2bdfe2969cc82d";
+    rev = "2b35e1e6d88f1ce073683991d1eff5284a32690f";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
     longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
@@ -68,7 +68,7 @@ in
       src = fetchurl {
         name = "vscode-server-${rev}.tar.gz";
         url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-        sha256 = "017g82h3jcygm6hi0s36ij8vxggz7p5j36nww5f53kn6a1s1wzcx";
+        sha256 = "1n2ss548xbjs8dj5jfppyknz7i7c1hvmg2pb046vaqbdjyixamjk";
       };
     };
 
