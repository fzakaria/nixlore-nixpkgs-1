From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 15:18:03 +0000
Message-ID: <397133.patch.42eee69522f1@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133/commits/42eee69522f1106e572411c79b617e329563026a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running fetch-deps in 'firejail', the sandbox will keep running
until all child processes are complete. Shutting these down explicitly
avoids the delay.

In a development shell, this may shut down the build server running for
the user, but only if 'postPhases' is run, which seems unlikely unless a
full build is being done. In this case it may be desiriable to to the
shutdown.

This will also have an effect in the nix sandbox, where presumably these
processes are currently left to be shutdown with a signal.
---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index fc4a5ba9f315..ef57624e4d7f 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -207,3 +207,9 @@ configureNuget() {
 if [[ -z ${dontConfigureNuget-} ]]; then
     appendToVar preConfigurePhases configureNuget
 fi
+
+shutdownDotnetBuildServer() {
+    dotnet build-server shutdown
+}
+
+appendToVar postPhases shutdownDotnetBuildServer
