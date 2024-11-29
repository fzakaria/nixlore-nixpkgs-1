From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added dotnet-dbus tool that generates C# code for D-Bus interfaces
Date: Fri, 29 Nov 2024 04:56:41 +0000
Message-ID: <360047.patch.25c633486e3a@nixpkgs.nixlore.dev>
In-Reply-To: <360047@nixpkgs.nixlore.dev>
References: <360047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360047/commits/25c633486e3aa517c3b8957fe793b44ad22e4a75
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-dbus/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/do/dotnet-dbus/package.nix

diff --git a/pkgs/by-name/do/dotnet-dbus/package.nix b/pkgs/by-name/do/dotnet-dbus/package.nix
new file mode 100644
index 000000000000..6b8608327a69
--- /dev/null
+++ b/pkgs/by-name/do/dotnet-dbus/package.nix
@@ -0,0 +1,23 @@
+{ buildDotnetGlobalTool, lib }:
+
+buildDotnetGlobalTool {
+  pname = "dotnet-dbus";
+  version = "0.21.2";
+
+  nugetName = "Tmds.DBus.Tool";
+  nugetHash = "sha256-PUJ0hvKJT/gReWkiBffw8B/oSPG/rNXISidwEQF8uzA=";
+
+  meta = with lib; {
+    description = "dotnet-dbus - Tmds.DBus tool for generating C# code from D-Bus XML interface descriptions";
+    longDescription = ''
+      Tmds.DBus is a library that can be used to connect to D-Bus from .NET applications.
+      This tool helps generate C# code from D-Bus XML interface descriptions.
+    '';
+    downloadPage = "https://www.nuget.org/packages/Tmds.DBus.Tool";
+    homepage = "https://github.com/tmds/Tmds.DBus";
+    changelog = "https://github.com/tmds/Tmds.DBus/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lostmsu ];
+    mainProgram = "dotnet-dbus";
+  };
+}
