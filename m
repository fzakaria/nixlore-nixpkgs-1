From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-away: init at 0.6.0
Date: Thu, 01 May 2025 15:22:18 +0000
Message-ID: <403340.patch.912d05f5abb3@nixpkgs.nixlore.dev>
In-Reply-To: <403340@nixpkgs.nixlore.dev>
References: <403340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403340/commits/912d05f5abb324536915ec1eb4e4bb6d826f11a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-away/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/go/go-away/package.nix

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
new file mode 100644
index 000000000000..1635ce9ef6f0
--- /dev/null
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+
+  # asset compression
+  brotli,
+  zopfli,
+
+  # wasm compilation
+  clang,
+  tinygo,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-away";
+  version = "0.6.0";
+
+  src = fetchFromGitea {
+    domain = "git.gammaspectra.live";
+    owner = "git";
+    repo = "go-away";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-txHS7KljO7t/VoRonsELPo8cELxpaDmQmD24Ta+kPMw=";
+  };
+
+  vendorHash = "sha256-bSIG7m7f/dexJeGbvCLSGCWZNEXXqrUdI1ArZuOBoeA=";
+
+  nativeBuildInputs = [
+    # build-compress.sh
+    brotli
+    zopfli
+
+    # build-wasm.sh
+    clang
+    tinygo
+  ];
+
+  postPatch = ''
+    patchShebangs *.sh
+  '';
+
+  preBuild = ''
+    ./build-compress.sh
+
+    # build-wasm.sh
+    export HOME=$(mktemp -d)
+    go generate -v ./...
+  '';
+
+  subPackages = [
+    "cmd/go-away"
+  ];
+
+  meta = {
+    changelog = "https://git.gammaspectra.live/git/go-away/releases/tag/${finalAttrs.src.tag}";
+    description = "Self-hosted abuse detection and rule enforcement against low-effort mass AI scraping and bots";
+    longDescription = ''
+      go-away sits in between your site and the Internet / upstream proxy.
+
+      Incoming requests can be selected by rules to be actioned or challenged to filter suspicious requests.
+
+      The tool is designed highly flexible so the operator can minimize impact to legit users, while surgically targeting heavy endpoints or scrapers.
+
+      Challenges can be transparent (not shown to user, depends on backend or other logic), non-JavaScript (challenges common browser properties), or custom JavaScript (from Proof of Work to fingerprinting or Captcha is supported)
+    '';
+    homepage = "https://git.gammaspectra.live/git/go-away";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
