From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] playwright-mcp: init at 0.0.29
Date: Sun, 29 Jun 2025 07:12:16 +0000
Message-ID: <420933.patch.af85613eb47a@nixpkgs.nixlore.dev>
In-Reply-To: <420933@nixpkgs.nixlore.dev>
References: <420933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420933/commits/af85613eb47ac4a662834c3d3e717f009c346c93
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playwright-mcp/package.nix | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/pl/playwright-mcp/package.nix

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
new file mode 100644
index 000000000000..15c003aff992
--- /dev/null
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  playwright-driver,
+  playwright-test,
+}:
+
+buildNpmPackage rec {
+  pname = "playwright-mcp";
+  version = "0.0.29";
+
+  src = fetchFromGitHub {
+    owner = "Microsoft";
+    repo = "playwright-mcp";
+    tag = "v${version}";
+    hash = "sha256-owSoE3+jSg09dFpM5wv7FJovzsX5ZMp/9IIQhkmSZt0=";
+  };
+
+  npmDepsHash = "sha256-jweIBhlVci8CFBIYlFp0opc1ilWMcHt0is4qgTiYNcQ=";
+
+  postInstall = ''
+    rm -r $out/lib/node_modules/@playwright/mcp/node_modules/playwright
+    rm -r $out/lib/node_modules/@playwright/mcp/node_modules/playwright-core
+    ln -s ${playwright-test}/lib/node_modules/playwright $out/lib/node_modules/@playwright/mcp/node_modules/playwright
+    ln -s ${playwright-test}/lib/node_modules/playwright-core $out/lib/node_modules/@playwright/mcp/node_modules/playwright-core
+
+    wrapProgram $out/bin/mcp-server-playwright \
+      --set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}
+  '';
+
+  passthru = {
+    # Package and playwright driver versions are tightly coupled.
+    skipBulkUpdate = true;
+  };
+
+  meta = {
+    changelog = "https://github.com/Microsoft/playwright-mcp/releases/tag/v${version}";
+    description = "Playwright MCP server";
+    homepage = "https://github.com/Microsoft/playwright-mcp";
+    license = lib.licenses.asl20;
+    mainProgram = "mcp-server-playwright";
+    maintainers = [ lib.maintainers.kalekseev ];
+  };
+}
