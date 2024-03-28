From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-repl: init at 0.1.216
Date: Thu, 28 Mar 2024 20:47:30 +0000
Message-ID: <299834.patch.bc7a9700e943@nixpkgs.nixlore.dev>
In-Reply-To: <299834@nixpkgs.nixlore.dev>
References: <299834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299834/commits/bc7a9700e943b5df3bc04e667e4ee0e4728a0d76
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-repl/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/do/dotnet-repl/package.nix

diff --git a/pkgs/by-name/do/dotnet-repl/package.nix b/pkgs/by-name/do/dotnet-repl/package.nix
new file mode 100644
index 000000000000..be1790159839
--- /dev/null
+++ b/pkgs/by-name/do/dotnet-repl/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+}:
+
+buildDotnetGlobalTool {
+  pname = "dotnet-repl";
+  version = "0.1.216";
+
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+
+  nugetHash = "sha256-JHatCW+hl2792S+HYeEbbYbCIS+N4DmOctqXB/56/HU=";
+
+  meta = {
+    description = "A polyglot REPL built on .NET Interactive";
+    homepage = "https://github.com/jonsequitur/dotnet-repl";
+    license = lib.licenses.mit;
+    mainProgram = "dotnet-repl";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
