From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reddit-tui: init at 0.3.4
Date: Tue, 08 Apr 2025 16:04:20 +0000
Message-ID: <397162.patch.28b8f26febb8@nixpkgs.nixlore.dev>
In-Reply-To: <397162@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162/commits/28b8f26febb8ed8887a2080b6994edb30a3740e7
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reddit-tui/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/re/reddit-tui/package.nix

diff --git a/pkgs/by-name/re/reddit-tui/package.nix b/pkgs/by-name/re/reddit-tui/package.nix
new file mode 100644
index 000000000000..810f998267af
--- /dev/null
+++ b/pkgs/by-name/re/reddit-tui/package.nix
@@ -0,0 +1,34 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  callPackage,
+}:
+buildGoModule (finalAttrs: {
+  pname = "reddit-tui";
+  version = "0.3.4";
+  src = fetchFromGitHub {
+    owner = "tonymajestro";
+    repo = "reddit-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FlGprSbt1/jTRe2p/aXt5f5aZAxnQlb6M70wvUdE9qk=";
+  };
+  vendorHash = "sha256-H2ukIIi30b8kGOjESXJGv/VW5pPgfxG2c3H6S4jRAA4=";
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/tonymajestro/reddit-tui/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/tonymajestro/reddit-tui";
+    description = "Terminal UI for reddit";
+    longDescription = ''
+      Due to suspected throttling by reddit, it might be necessary to use a [redlib backend](https://github.com/redlib-org/redlib) to enable this package to work.
+      See [the Docs](https://github.com/tonymajestro/reddit-tui#configuration-files) on how to do that.
+    '';
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.LazilyStableProton ];
+    mainProgram = "reddittui";
+  };
+})
