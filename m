From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.dtrace: fix build
Date: Thu, 30 Nov 2023 01:31:16 +0000
Message-ID: <271079.patch.5b65599fac38@nixpkgs.nixlore.dev>
In-Reply-To: <271079@nixpkgs.nixlore.dev>
References: <271079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271079/commits/5b65599fac3892715219e446674bee86af4eb056
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/darwin/apple-source-releases/dtrace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix b/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix
index afff7897488e..ab888e97c032 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix
@@ -21,6 +21,8 @@ appleDerivation {
       --replace /usr/bin/ld ${stdenv.cc.bintools.bintools}/bin/ld \
       --replace /usr/lib/dtrace/dt_cpp.h $out/include/dt_cpp.h \
       --replace /usr/lib/dtrace $out/lib/dtrace
+    substituteInPlace libdtrace/dt_proc_apple.c \
+      --replace "extern dt_proc_rdwatch" "extern int dt_proc_rdwatch"
     substituteInPlace libproc/libproc.c \
       --replace "#include <sandbox/rootless.h>" ""
   '';
