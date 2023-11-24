From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: fix crashes due to statically linked libstdc++
Date: Fri, 24 Nov 2023 17:26:09 +0000
Message-ID: <269680.patch.7c37839a447a@nixpkgs.nixlore.dev>
In-Reply-To: <269680@nixpkgs.nixlore.dev>
References: <269680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269680/commits/7c37839a447a5754af6fe060c70ca52a7a12db1b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cc-wrapper currently only supplies libstdcc++.a in its search paths,
which causes bugs described as described in the upstream mozbz issue.

Work around this by passing a search path that includes the dynamically
linked version.

Upstream-Bug: https://bugzilla.mozilla.org/show_bug.cgi?id=1861365
Co-Authored-By: Sergei Trofimovich <slyich@gmail.com>
Closes: #269571
---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index aadbb32d6e02..815fe5383ade 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -516,6 +516,11 @@ buildStdenv.mkDerivation ({
     LDFLAGS = "-Wl,-rpath,${placeholder "out"}/lib/${binaryName}";
   };
 
+  # workaround for clang statically linking against libstdc++
+  NIX_LDFLAGS = lib.optionals stdenv.cc.isGNU [
+    "-L${stdenv.cc.cc.lib}/lib"
+  ];
+
   # tests were disabled in configureFlags
   doCheck = false;
 
