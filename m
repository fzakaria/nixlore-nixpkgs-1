From: "Taha YASSINE" <yassinetaha1997@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codegrab: init at 1.0.7
Date: Wed, 23 Apr 2025 19:40:13 +0000
Message-ID: <401213.patch.b1b8bb11280d@nixpkgs.nixlore.dev>
In-Reply-To: <401213@nixpkgs.nixlore.dev>
References: <401213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401213/commits/b1b8bb11280df3e84feed34202852257ffdf6131
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codegrab/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/codegrab/package.nix

diff --git a/pkgs/by-name/co/codegrab/package.nix b/pkgs/by-name/co/codegrab/package.nix
new file mode 100644
index 000000000000..d30d6cbe5de3
--- /dev/null
+++ b/pkgs/by-name/co/codegrab/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "codegrab";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "epilande";
+    repo = "codegrab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gKxvPcAZ8TnECAs3iMkFfZKdaq8vkLz/T9MUBWk4MfQ=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorHash = "sha256-u9pVOZOwK6xLdR4tlWN2eBoJZ2ziPEdJv78uCV0Suus=";
+
+  checkFlags = [
+    "-skip=TestParseSizeString"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/epilande/codegrab/internal/utils.Version=${finalAttrs.version}"
+  ];
+
+  # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X=github.com/epilande/codegrab/internal/utils.CommitSHA=$(cat COMMIT)"
+  '';
+
+  meta = {
+    description = "Interactive CLI tool for selecting and bundling code into a single, LLM-ready output file";
+    homepage = "https://github.com/epilande/codegrab";
+    changelog = "https://github.com/epilande/codegrab/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taha-yassine ];
+    mainProgram = "grab";
+  };
+})
