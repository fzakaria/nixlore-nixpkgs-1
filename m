From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsnet-serve: init at 1.3.2
Date: Sun, 29 Jun 2025 16:58:14 +0000
Message-ID: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
In-Reply-To: <421056@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056/commits/578ed1916be703cea8b9af5d94762805b2960be9
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsnet-serve/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsnet-serve/package.nix

diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
new file mode 100644
index 000000000000..3a211f9e4e4b
--- /dev/null
+++ b/pkgs/by-name/ts/tsnet-serve/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tsnet-serve";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "shayne";
+    repo = "tsnet-serve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4kFh2Gh3XQOVHzZJCvGNE2eacvBGuhiCw+7Rid/fIT4=";
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out show --format='%h' HEAD --quiet > $out/ldflags_revision
+      date --utc --date="@$(git -C $out show --format='%ct' HEAD --quiet)" +'%Y-%m-%dT%H:%M:%SZ' > $out/ldflags_buildDate
+      rm -rf $out/.git
+    '';
+  };
+
+  vendorHash = "sha256-29u6OFErZXI/oWLJIB4oyvr+hNMQPKREtm2OlnyL+6Y=";
+
+  # Add version information fetched from the repository to ldflags.
+  ldflags = [
+    "-X main.version=v${finalAttrs.version}"
+  ];
+  preBuild = ''
+    ldflags+=" -X main.revision=$(cat ldflags_revision)"
+    ldflags+=" -X main.buildDate=$(cat ldflags_buildDate)"
+  '';
+
+  meta = {
+    description = "Expose HTTP applications to a Tailscale Tailnet network";
+    homepage = "https://github.com/shayne/tsnet-serve";
+    changelog = "https://github.com/shayne/tsnet-serve/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "tsnet-serve";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ananthb ];
+  };
+})
