From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plandex: init at 0.8.3
Date: Tue, 16 Apr 2024 22:02:37 +0000
Message-ID: <304645.patch.21e840f030b2@nixpkgs.nixlore.dev>
In-Reply-To: <304645@nixpkgs.nixlore.dev>
References: <304645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304645/commits/21e840f030b21e5e0877d5a7ce6d721165335c0f
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plandex/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pl/plandex/package.nix

diff --git a/pkgs/by-name/pl/plandex/package.nix b/pkgs/by-name/pl/plandex/package.nix
new file mode 100644
index 000000000000..739dc55d8fba
--- /dev/null
+++ b/pkgs/by-name/pl/plandex/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, runCommand
+, nix-update-script
+,
+}:
+let
+  fetchSrc = version: hash: fetchFromGitHub {
+    owner = "plandex-ai";
+    repo = "plandex";
+    rev = "refs/tags/cli/v${version}";
+    hash = hash;
+  };
+  fetchSurvey = version: hash: fetchFromGitHub {
+    owner = "plandex-ai";
+    repo = "survey";
+    rev = "refs/tags/v${version}";
+    hash = hash;
+  };
+in
+buildGoModule rec {
+  pname = "plandex";
+  version = "0.8.3";
+  hash = "sha256-+eLvdiP24ZX7DvNCzSHehShSjGK9XQ5b3wHzQozR91w=";
+
+  surveyVersion = "2.3.7";
+  surveyHash = "sha256-SWOmUxKdS3wZxEDZCuyTmB1DA29GoaYj5M1e0ivllCg=";
+
+  src = runCommand "sources" { } ''
+    mkdir $out
+    cp -a ${fetchSrc version hash} $out/plandex
+    cp -a ${fetchSurvey surveyVersion surveyHash} $out/survey
+  '';
+  sourceRoot = "sources/plandex/app/cli";
+
+  vendorHash = "sha256-kCM0SLE8jqrB21HBNi5aK9h90XqCKAmHC2iEDbOt4Uw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "An open source, terminal-based AI coding engine for complex tasks.";
+    changelog = "https://github.com/plandex-ai/plandex/releases/tag/cli/v${version}";
+    homepage = "https://plandex.ai/";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [
+      mattchrist
+    ];
+    mainProgram = "plandex";
+  };
+}
