From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet-ef: init at 9.0.0
Date: Mon, 02 Dec 2024 20:15:56 +0000
Message-ID: <361198.patch.483129311207@nixpkgs.nixlore.dev>
In-Reply-To: <361198@nixpkgs.nixlore.dev>
References: <361198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361198/commits/4831293112076b1483ce8d80952e0657a7915a92
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - the core tool of .NET Entity Framework
---
 pkgs/by-name/do/dotnet-ef/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/do/dotnet-ef/package.nix

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
new file mode 100644
index 000000000000..06bb8ebab33a
--- /dev/null
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -0,0 +1,22 @@
+{ buildDotnetGlobalTool, lib }:
+
+buildDotnetGlobalTool {
+  pname = "dotnet-ef";
+  version = "9.0.0";
+
+  nugetHash = "sha256-/Ru/H2WXX/SCqF2s0M1DJkaw+6Nikm+ccrveqiOXggA=";
+
+  meta = {
+    description = "The Entity Framework Core tools help with design-time development tasks.";
+    longDescription = ''
+      The Entity Framework Core tools help with design-time development tasks.
+      They're primarily used to manage Migrations and to scaffold a DbContext and entity types by reverse engineering the schema of a database.
+    '';
+    downloadPage = "https://www.nuget.org/packages/dotnet-ef";
+    homepage = "https://learn.microsoft.com/en-us/ef/core/cli/dotnet";
+    changelog = "https://learn.microsoft.com/en-us/ef/core/what-is-new/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lostmsu ];
+    mainProgram = "dotnet-ef";
+  };
+}
