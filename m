From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocpdf: 0.3.3 -> 0.3.9
Date: Sat, 19 Oct 2024 02:42:59 +0000
Message-ID: <347968.r2379197251@nixpkgs.nixlore.dev>
In-Reply-To: <347968@nixpkgs.nixlore.dev>
References: <347968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347968#pullrequestreview-2379197251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to enable the checkPhase, please make sure the checks are actually run. I tested this on linux and darwin

Proposed patch
```patch
diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
index b6cc7364b6d1..b2136973fc8d 100644
--- a/pkgs/by-name/to/tocpdf/package.nix
+++ b/pkgs/by-name/to/tocpdf/package.nix
@@ -28,17 +28,21 @@ python3Packages.buildPythonApplication rec {
     tqdm
   ];

-  optional-dependencies = with python3Packages; {
-    dev = [
-      pytest
-    ];
-  };
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # touches network
+    "test_read_toc"
+  ];

   pythonImportsCheck = [ "tocPDF" ];

   meta = {
     description = "Automatic CLI tool for generating outline of PDFs based on the table of contents";
     homepage = "https://github.com/kszenes/tocPDF";
+    changelog = "https://github.com/kszenes/tocPDF/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dansbandit ];
     mainProgram = "tocPDF";
```
_How to apply (pick one):_

a. `curl -L "https://gist.github.com/pbsds/35181ed2cf8d1c2306a1cbd7015cbd3b/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
