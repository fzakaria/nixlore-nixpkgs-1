From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] jetbrains.plugins: github-copilot: Use correct agent path
Date: Thu, 15 Aug 2024 05:09:02 +0000
Message-ID: <334777.patch.d4f311a338a1@nixpkgs.nixlore.dev>
In-Reply-To: <334777@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777/commits/d4f311a338a1f29c0c2e117f378193cc51470ace
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/specialPlugins.nix             | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
index e6e00962c9de..dcd6554c791d 100644
--- a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
@@ -38,7 +38,10 @@
     # Github Copilot
     # Modified version of https://github.com/ktor/nixos/commit/35f4071faab696b2a4d86643726c9dd3e4293964
     buildPhase = ''
-      agent="copilot-agent/bin/copilot-agent-linux"
+      agent='copilot-agent/native/${lib.toLower stdenv.hostPlatform.uname.system}${{
+        x86_64 = "-x64";
+        aarch64 = "-arm64";
+      }.${stdenv.hostPlatform.uname.processor} or ""}/copilot-language-server'
       orig_size=$(stat --printf=%s $agent)
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $agent
       patchelf --set-rpath ${lib.makeLibraryPath [glibc gcc-unwrapped]} $agent
