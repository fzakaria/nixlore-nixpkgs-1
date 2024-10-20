From: "Thomas Eizinger" <thomas@eizinger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Also patch `zsh` launcher
Date: Sun, 20 Oct 2024 10:13:22 +0000
Message-ID: <349988.patch.435051f990d1@nixpkgs.nixlore.dev>
In-Reply-To: <349988@nixpkgs.nixlore.dev>
References: <349988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349988/commits/435051f990d1cbf724a8973e6d8449f686cba18f
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/elixir-ls/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
index cfda8d21a495..3bf8c57b7543 100644
--- a/pkgs/development/beam-modules/elixir-ls/default.nix
+++ b/pkgs/development/beam-modules/elixir-ls/default.nix
@@ -52,12 +52,14 @@ mixRelease {
     substitute release/debug_adapter.sh $out/bin/elixir-debug-adapter \
       --replace 'exec "''${dir}/launch.sh"' "exec $out/lib/launch.sh"
     chmod +x $out/bin/elixir-debug-adapter
-    # prepare the launcher
+    # prepare the launchers
     substituteInPlace $out/lib/launch.sh \
       --replace "ERL_LIBS=\"\$SCRIPTPATH:\$ERL_LIBS\"" \
                 "ERL_LIBS=$out/lib:\$ERL_LIBS" \
       --replace "exec elixir" "exec ${elixir}/bin/elixir" \
       --replace 'echo "" | elixir' "echo \"\" | ${elixir}/bin/elixir"
+    substituteInPlace $out/lib/exec.zsh \
+      --replace "exec elixir" "exec ${elixir}/bin/elixir"
     runHook postInstall
   '';
 
