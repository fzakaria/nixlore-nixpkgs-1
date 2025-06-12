From: "airRnot1106" <yngw.rintaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazynpm: init at 0.1.4
Date: Thu, 12 Jun 2025 14:26:32 +0000
Message-ID: <416160.patch.ec274619509d@nixpkgs.nixlore.dev>
In-Reply-To: <416160@nixpkgs.nixlore.dev>
References: <416160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416160/commits/ec274619509db382f0bfebc012e3071800564773
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazynpm/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/la/lazynpm/package.nix

diff --git a/pkgs/by-name/la/lazynpm/package.nix b/pkgs/by-name/la/lazynpm/package.nix
new file mode 100644
index 000000000000..c2e9f2df7c80
--- /dev/null
+++ b/pkgs/by-name/la/lazynpm/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazynpm";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "jesseduffield";
+    repo = "lazynpm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tMUM9GzzTwp/C9hET301LrdWJzVSMYabSQxM78WdE9M=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+    "-X=main.buildSource=nixpkgs"
+  ];
+
+  meta = {
+    description = "Terminal UI for npm";
+    homepage = "https://github.com/jesseduffield/lazynpm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "lazynpm";
+  };
+})
