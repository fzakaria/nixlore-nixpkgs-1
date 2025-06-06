From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: init at 0.4.2
Date: Fri, 06 Jun 2025 17:11:27 +0000
Message-ID: <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
In-Reply-To: <414556@nixpkgs.nixlore.dev>
References: <414556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414556/commits/231e7bf148b44158b432bbfc8b029d9da45feeb1
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-grafana/package.nix

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
new file mode 100644
index 000000000000..8c484ab118f1
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mcp-grafana";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "mcp-grafana";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3w6xnDAcuDMZPr6lGGh0FpcyG2fRpkeVcJlZMdszu/g=";
+  };
+
+  vendorHash = "sha256-61nn/p6Un+uHuPK4hipJ3A2DhAEqpWTGefM8ENAOP1E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    rm $out/bin/jsonschema
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "MCP server for Grafana";
+    homepage = "https://github.com/grafana/mcp-grafana";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pilz ];
+    mainProgram = "mcp-grafana";
+  };
+})
