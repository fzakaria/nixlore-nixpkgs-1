From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade-assistant: init at 0.5.820
Date: Tue, 29 Oct 2024 02:38:52 +0000
Message-ID: <352011.patch.17cb1c22c66f@nixpkgs.nixlore.dev>
In-Reply-To: <352011@nixpkgs.nixlore.dev>
References: <352011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352011/commits/17cb1c22c66f211e99d79da7e3429964ab7b37ca
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upgrade-assistant/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/up/upgrade-assistant/package.nix

diff --git a/pkgs/by-name/up/upgrade-assistant/package.nix b/pkgs/by-name/up/upgrade-assistant/package.nix
new file mode 100644
index 000000000000..4550a3f7b71e
--- /dev/null
+++ b/pkgs/by-name/up/upgrade-assistant/package.nix
@@ -0,0 +1,16 @@
+{ lib, buildDotnetGlobalTool }:
+buildDotnetGlobalTool {
+  pname = "upgrade-assistant";
+  version = "0.5.820";
+
+  nugetHash = "sha256-GB+q5aZRkBTeXUbIPjkPsll6pSI/H6Iyh5mY53uT284=";
+
+  meta = {
+    homepage = "https://github.com/dotnet/upgrade-assistant";
+    description = "Tool to assist developers in upgrading .NET Framework applications to .NET 6 and beyond";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    mainProgram = "ugprade-assistant";
+    platforms = lib.platforms.all;
+  };
+}
