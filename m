From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-lang: init at 0.9.1
Date: Wed, 16 Oct 2024 20:08:24 +0000
Message-ID: <349128.patch.ffcfc42d4435@nixpkgs.nixlore.dev>
In-Reply-To: <349128@nixpkgs.nixlore.dev>
References: <349128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349128/commits/ffcfc42d4435d09c2c7e56da5564409518dd1871
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-lang/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/go/goose-lang/package.nix

diff --git a/pkgs/by-name/go/goose-lang/package.nix b/pkgs/by-name/go/goose-lang/package.nix
new file mode 100644
index 000000000000..4d2f96fca783
--- /dev/null
+++ b/pkgs/by-name/go/goose-lang/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "goose-lang";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "goose-lang";
+    repo = "goose";
+    rev = "v${version}";
+    hash = "sha256-P26Q21MWrne1pB3/EvLYp2i8Xw7oG9Waer2hhHyco1A=";
+  };
+
+  vendorHash = "sha256-HCJ8v3TSv4UrkOsRuENWVz5Z7zQ1UsOygx0Mo7MELzY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Goose converts a small subset of Go to Coq";
+    homepage = "https://github.com/goose-lang/goose";
+    changelog = "https://github.com/goose-lang/goose/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    mainProgram = "goose";
+  };
+}
