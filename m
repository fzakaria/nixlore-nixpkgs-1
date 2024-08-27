From: "Bot_wxt1221" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf-tool: init at 202405140250
Date: Tue, 27 Aug 2024 11:56:42 +0000
Message-ID: <337695.patch.13413a728126@nixpkgs.nixlore.dev>
In-Reply-To: <337695@nixpkgs.nixlore.dev>
References: <337695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337695/commits/13413a728126be4cdb5357bd7de30f2978344b1b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf-tool/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cf/cf-tool/package.nix

diff --git a/pkgs/by-name/cf/cf-tool/package.nix b/pkgs/by-name/cf/cf-tool/package.nix
new file mode 100644
index 000000000000..044a7f7e602b
--- /dev/null
+++ b/pkgs/by-name/cf/cf-tool/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "cf-tool";
+  version = "202405140250";
+
+  src = fetchFromGitHub {
+    owner = "sempr";
+    repo = "cf-tool";
+    rev = version;
+    hash = "sha256-D+mJJw1+ImCrFpsv8HmaAwWqjYvUWouh8mgQ7hJxMrc=";
+  };
+
+  vendorHash = "sha256-R+mzfH9f422+WTiwIbDoBeEc+YYbW3tisUPlqrnFWbg=";
+
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Codeforces CLI (Submit, Parse, Test, etc.). Support Contests, Gym, Groups, acmsguru, Windows, macOS, Linux, 7 MB";
+    homepage = "https://github.com/sempr/cf-tool";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bot-wxt1221 ];
+    mainProgram = "cf";
+  };
+}
