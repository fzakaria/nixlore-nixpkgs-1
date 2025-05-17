From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gorched: init at 1.6
Date: Sat, 17 May 2025 11:40:53 +0000
Message-ID: <407903.patch.7baa40360eb4@nixpkgs.nixlore.dev>
In-Reply-To: <407903@nixpkgs.nixlore.dev>
References: <407903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407903/commits/7baa40360eb4978d3369f1fb7725d1d715cc6569
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gorched/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/gorched/package.nix

diff --git a/pkgs/by-name/go/gorched/package.nix b/pkgs/by-name/go/gorched/package.nix
new file mode 100644
index 000000000000..2ac768a5fa9b
--- /dev/null
+++ b/pkgs/by-name/go/gorched/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gorched";
+  version = "1.6";
+
+  src = fetchFromGitHub {
+    owner = "zladovan";
+    repo = "gorched";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cT6wkWUlz3ixv7Mu5143I5NxjfwhKQ6bLwrW3BwTtTQ=";
+  };
+  vendorHash = "sha256-9fucarQKltIxV8j8L+yQ6Fa7IRIhoQCNxcG21KYOpuw=";
+
+  postPatch = ''
+    mkdir ./cmd/gorched
+    mv ./cmd/main.go ./cmd/gorched/main.go
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = ''Terminal based game written in Go inspired by "The Mother of all games" Scorched Earth'';
+    homepage = "https://github.com/zladovan/gorched";
+    changelog = "https://github.com/zladovan/gorched/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "gorched";
+  };
+})
