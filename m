From: "Robin" <github@spampert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docfx: init at 2.78.3
Date: Tue, 04 Mar 2025 14:14:57 +0000
Message-ID: <387018.patch.c24a0562ceab@nixpkgs.nixlore.dev>
In-Reply-To: <387018@nixpkgs.nixlore.dev>
References: <387018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387018/commits/c24a0562ceab9698796e90f7f4420b30a4e935f0
X-GitHub-Login: SemtexError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docfx/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/do/docfx/package.nix

diff --git a/pkgs/by-name/do/docfx/package.nix b/pkgs/by-name/do/docfx/package.nix
new file mode 100644
index 000000000000..e1d14f4f4f61
--- /dev/null
+++ b/pkgs/by-name/do/docfx/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+}:
+
+buildDotnetGlobalTool {
+  pname = "docfx";
+  version = "2.78.3";
+
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+
+  nugetHash = "sha256-hLb6OmxqXOOxFaq/N+aZ0sAzEYjU0giX3c1SWQtKDbs=";
+
+  meta = {
+    description = "Build your technical documentation site with docfx, with landing pages, markdown, API reference docs for .NET, REST API and more";
+    homepage = "https://github.com/dotnet/docfx";
+    license = lib.licenses.mit;
+    mainProgram = "docfx";
+    maintainers = with lib.maintainers; [ semtexerror ];
+  };
+}
