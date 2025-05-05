From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix checkPhase
Date: Mon, 05 May 2025 19:02:52 +0000
Message-ID: <404447.patch.b09bc4708a13@nixpkgs.nixlore.dev>
In-Reply-To: <404447@nixpkgs.nixlore.dev>
References: <404447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404447/commits/b09bc4708a13b75cbcb4d80abaa0e9f348c7fdfe
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently added tests invoke a code path that prints shell escape
sequences to colorize text output [0], which causes test failures. By
explicitly setting an enviroment variable to disable color output, we
can make tests pass.

[0] https://github.com/authzed/zed/commit/b8f5a752102cfe9074cad499cb278a4f60239f25
[1] https://github.com/gookit/color/blob/860732ea1d6ca419b079475751c7944f48afb790/README.md?plain=1#L39

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/servers/spicedb/zed.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/spicedb/zed.nix b/pkgs/servers/spicedb/zed.nix
index 6956e6ae99a0..db9cd4dcf984 100644
--- a/pkgs/servers/spicedb/zed.nix
+++ b/pkgs/servers/spicedb/zed.nix
@@ -19,6 +19,10 @@ buildGoModule rec {
 
   ldflags = [ "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'" ];
 
+  preCheck = ''
+    export NO_COLOR=true
+  '';
+
   meta = with lib; {
     description = "Command line for managing SpiceDB";
     mainProgram = "zed";
