From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] buildDenoPackage: add tests
Date: Mon, 23 Jun 2025 13:09:06 +0000
Message-ID: <419255.patch.acf826e8e675@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255/commits/acf826e8e67524fdcc20497f256743c0fe3b2046
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/build-deno-package/.gitignore       |   3 +
 .../build-deno-package/binaries/default.nix   |  43 ++++
 .../binaries/just-jsr/.gitignore              |   3 +
 .../binaries/just-jsr/deno.json               |  11 +
 .../binaries/just-jsr/deno.lock               |  21 ++
 .../binaries/just-jsr/main.ts                 |  13 +
 .../binaries/with-https-and-npm/.gitignore    |   3 +
 .../binaries/with-https-and-npm/deno.json     |  16 ++
 .../binaries/with-https-and-npm/deno.lock     | 221 +++++++++++++++++
 .../binaries/with-https-and-npm/main.ts       |  23 ++
 .../binaries/with-https/.gitignore            |   3 +
 .../binaries/with-https/deno.json             |  14 ++
 .../binaries/with-https/deno.lock             |  50 ++++
 .../binaries/with-https/main.ts               |  18 ++
 pkgs/test/build-deno-package/default.nix      |   4 +
 .../build-deno-package/external/default.nix   |  67 +++++
 pkgs/test/build-deno-package/shell.nix        |   9 +
 .../build-deno-package/workspaces/.gitignore  |   3 +
 .../build-deno-package/workspaces/default.nix |  41 ++++
 .../build-deno-package/workspaces/deno.json   |   7 +
 .../build-deno-package/workspaces/deno.lock   | 231 ++++++++++++++++++
 .../workspaces/sub1/deno.json                 |  13 +
 .../workspaces/sub1/main.ts                   |  18 ++
 .../workspaces/sub2/deno.json                 |  13 +
 .../workspaces/sub2/main.ts                   |  18 ++
 pkgs/test/default.nix                         |   2 +
 26 files changed, 868 insertions(+)
 create mode 100644 pkgs/test/build-deno-package/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/default.nix
 create mode 100644 pkgs/test/build-deno-package/binaries/just-jsr/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/just-jsr/deno.json
 create mode 100644 pkgs/test/build-deno-package/binaries/just-jsr/deno.lock
 create mode 100644 pkgs/test/build-deno-package/binaries/just-jsr/main.ts
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https-and-npm/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https/deno.json
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https/deno.lock
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https/main.ts
 create mode 100644 pkgs/test/build-deno-package/default.nix
 create mode 100644 pkgs/test/build-deno-package/external/default.nix
 create mode 100644 pkgs/test/build-deno-package/shell.nix
 create mode 100644 pkgs/test/build-deno-package/workspaces/.gitignore
 create mode 100644 pkgs/test/build-deno-package/workspaces/default.nix
 create mode 100644 pkgs/test/build-deno-package/workspaces/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/deno.lock
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub1/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub1/main.ts
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub2/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub2/main.ts

diff --git a/pkgs/test/build-deno-package/.gitignore b/pkgs/test/build-deno-package/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/default.nix b/pkgs/test/build-deno-package/binaries/default.nix
new file mode 100644
index 000000000000..3ecfea16774b
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/default.nix
@@ -0,0 +1,43 @@
+{ nix-gitignore, buildDenoPackage }:
+{
+  just-jsr-linux = buildDenoPackage rec {
+    pname = "test-deno-build-binaries-just-jsr-${targetSystem}";
+    version = "0.1.0";
+    src = nix-gitignore.gitignoreSource [ ] ./just-jsr;
+    binaryEntrypointPath = "./main.ts";
+    denoDepsHash = "sha256-KKJxjrvgmtohU4nZc6JOLlRkOAEFLZV5ZS02AtEf8n8=";
+    targetSystem = "x86_64-linux";
+  };
+  with-https-linux = buildDenoPackage rec {
+    pname = "test-deno-build-binaries-with-https-${targetSystem}";
+    version = "0.1.0";
+    denoDepsHash = "sha256-LHVhHbMRiCp5HlJIjKYiBwiRqgrTc2+37c5SimM2up8=";
+    src = nix-gitignore.gitignoreSource [ ] ./with-https;
+    denoCompileFlags = [ "--allow-import=unpkg.com:443,jsr.io:443,deno.land:443,esm.sh:443" ];
+    binaryEntrypointPath = "./main.ts";
+    targetSystem = "x86_64-linux";
+  };
+  with-https-and-npm-linux = buildDenoPackage rec {
+    pname = "test-deno-build-binaries-with-https-and-npm-${targetSystem}";
+    version = "0.1.0";
+    denoDepsHash = "sha256-l3uKWyVNCGNd/yJXTInbaVIsWqfaqh6NKroKkUubcaQ=";
+    src = nix-gitignore.gitignoreSource [ ] ./with-https-and-npm;
+    denoCompileFlags = [ "--allow-import=unpkg.com:443,jsr.io:443,deno.land:443,esm.sh:443" ];
+    binaryEntrypointPath = "./main.ts";
+    targetSystem = "x86_64-linux";
+  };
+  # mac =
+  # let
+  #   targetSystem = "aarch64-darwin";
+  #  macpkgs = import ../../../../default.nix  { crossSystem = { config = "arm64-apple-darwin"; };};
+  # in
+  # buildDenoPackage {
+  #   pname = "test-deno-build-binaries-${targetSystem}";
+  #   version = "0.1.0";
+  #   denoDepsHash = "";
+  #   src = nix-gitignore.gitignoreSource [ ] ./.;
+  #   binaryEntrypointPath = "./main.ts";
+  #   denortPackage = macpkgs.denort;
+  #   inherit targetSystem;
+  # };
+}
diff --git a/pkgs/test/build-deno-package/binaries/just-jsr/.gitignore b/pkgs/test/build-deno-package/binaries/just-jsr/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/just-jsr/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/just-jsr/deno.json b/pkgs/test/build-deno-package/binaries/just-jsr/deno.json
new file mode 100644
index 000000000000..cb00df45a8df
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/just-jsr/deno.json
@@ -0,0 +1,11 @@
+{
+  "name": "say",
+  "tasks": {
+      "build": "deno run --allow-all main.ts"
+  },
+  "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17"
+  },
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/binaries/just-jsr/deno.lock b/pkgs/test/build-deno-package/binaries/just-jsr/deno.lock
new file mode 100644
index 000000000000..d7f906e3631f
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/just-jsr/deno.lock
@@ -0,0 +1,21 @@
+{
+  "version": "5",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "workspace": {
+    "dependencies": [
+      "jsr:@luca/cases@1.0.0",
+      "jsr:@std/cli@1.0.17"
+    ]
+  }
+}
diff --git a/pkgs/test/build-deno-package/binaries/just-jsr/main.ts b/pkgs/test/build-deno-package/binaries/just-jsr/main.ts
new file mode 100644
index 000000000000..f352b0c9be1a
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/just-jsr/main.ts
@@ -0,0 +1,13 @@
+import { camelCase } from "@luca/cases";
+import { parseArgs } from "@std/cli";
+
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+console.log(camelCase(flags.text));
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/.gitignore b/pkgs/test/build-deno-package/binaries/with-https-and-npm/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
new file mode 100644
index 000000000000..b0abc5639a36
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
@@ -0,0 +1,16 @@
+{
+  "name": "say",
+  "tasks": {
+      "build": "deno run --allow-all main.ts"
+  },
+  "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17",
+      "cases": "https://deno.land/x/case@2.2.0/mod.ts",
+      "cowsay": "https://esm.sh/cowsay@1.6.0",
+      "camelcase": "https://unpkg.com/camelcase@8.0.0",
+      "cowsay-esm": "https://esm.sh/cowsay@1.6.0",
+      "cowsay": "npm:cowsay@1.6.0"
+  },
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
new file mode 100644
index 000000000000..0601e67a61f8
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
@@ -0,0 +1,221 @@
+{
+  "version": "5",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17",
+    "npm:cowsay@1.6.0": "1.6.0"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "npm": {
+    "ansi-regex@3.0.1": {
+      "integrity": "sha512-+O9Jct8wf++lXxxFc4hc8LsjaSq0HFzzL7cVsw8pRDIPdjKD2mT4ytDZlLuSBZ4cLKZFXIrMGO7DbQCtMJJMKw=="
+    },
+    "ansi-regex@5.0.1": {
+      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ=="
+    },
+    "ansi-styles@4.3.0": {
+      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg==",
+      "dependencies": [
+        "color-convert"
+      ]
+    },
+    "camelcase@5.3.1": {
+      "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg=="
+    },
+    "cliui@6.0.0": {
+      "integrity": "sha512-t6wbgtoCXvAzst7QgXxJYqPt0usEfbgQdftEPbLL/cvv6HPE5VgvqCuAIDR0NgU52ds6rFwqrgakNLrHEjCbrQ==",
+      "dependencies": [
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1",
+        "wrap-ansi"
+      ]
+    },
+    "color-convert@2.0.1": {
+      "integrity": "sha512-RRECPsj7iu/xb5oKYcsFHSppFNnsj/52OVTRKb4zP5onXwVF3zVmmToNcOfGC+CRDpfK/U584fMg38ZHCaElKQ==",
+      "dependencies": [
+        "color-name"
+      ]
+    },
+    "color-name@1.1.4": {
+      "integrity": "sha512-dOy+3AuW3a2wNbZHIuMZpTcgjGuLU/uBL/ubcZF9OXbDo8ff4O8yVp5Bf0efS8uEoYo5q4Fx7dY9OgQGXgAsQA=="
+    },
+    "cowsay@1.6.0": {
+      "integrity": "sha512-8C4H1jdrgNusTQr3Yu4SCm+ZKsAlDFbpa0KS0Z3im8ueag+9pGOf3CrioruvmeaW/A5oqg9L0ar6qeftAh03jw==",
+      "dependencies": [
+        "get-stdin",
+        "string-width@2.1.1",
+        "strip-final-newline",
+        "yargs"
+      ],
+      "bin": true
+    },
+    "decamelize@1.2.0": {
+      "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA=="
+    },
+    "emoji-regex@8.0.0": {
+      "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A=="
+    },
+    "find-up@4.1.0": {
+      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw==",
+      "dependencies": [
+        "locate-path",
+        "path-exists"
+      ]
+    },
+    "get-caller-file@2.0.5": {
+      "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg=="
+    },
+    "get-stdin@8.0.0": {
+      "integrity": "sha512-sY22aA6xchAzprjyqmSEQv4UbAAzRN0L2dQB0NlN5acTTK9Don6nhoc3eAbUnpZiCANAMfd/+40kVdKfFygohg=="
+    },
+    "is-fullwidth-code-point@2.0.0": {
+      "integrity": "sha512-VHskAKYM8RfSFXwee5t5cbN5PZeq1Wrh6qd5bkyiXIf6UQcN6w/A0eXM9r6t8d+GYOh+o6ZhiEnb88LN/Y8m2w=="
+    },
+    "is-fullwidth-code-point@3.0.0": {
+      "integrity": "sha512-zymm5+u+sCsSWyD9qNaejV3DFvhCKclKdizYaJUuHA83RLjb7nSuGnddCHGv0hk+KY7BMAlsWeK4Ueg6EV6XQg=="
+    },
+    "locate-path@5.0.0": {
+      "integrity": "sha512-t7hw9pI+WvuwNJXwk5zVHpyhIqzg2qTlklJOf0mVxGSbe3Fp2VieZcduNYjaLDoy6p9uGpQEGWG87WpMKlNq8g==",
+      "dependencies": [
+        "p-locate"
+      ]
+    },
+    "p-limit@2.3.0": {
+      "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
+      "dependencies": [
+        "p-try"
+      ]
+    },
+    "p-locate@4.1.0": {
+      "integrity": "sha512-R79ZZ/0wAxKGu3oYMlz8jy/kbhsNrS7SKZ7PxEHBgJ5+F2mtFW2fK2cOtBh1cHYkQsbzFV7I+EoRKe6Yt0oK7A==",
+      "dependencies": [
+        "p-limit"
+      ]
+    },
+    "p-try@2.2.0": {
+      "integrity": "sha512-R4nPAVTAU0B9D35/Gk3uJf/7XYbQcyohSKdvAxIRSNghFl4e71hVoGnBNQz9cWaXxO2I10KTC+3jMdvvoKw6dQ=="
+    },
+    "path-exists@4.0.0": {
+      "integrity": "sha512-ak9Qy5Q7jYb2Wwcey5Fpvg2KoAc/ZIhLSLOSBmRmygPsGwkVVt0fZa0qrtMz+m6tJTAHfZQ8FnmB4MG4LWy7/w=="
+    },
+    "require-directory@2.1.1": {
+      "integrity": "sha512-fGxEI7+wsG9xrvdjsrlmL22OMTTiHRwAMroiEeMgq8gzoLC/PQr7RsRDSTLUg/bZAZtF+TVIkHc6/4RIKrui+Q=="
+    },
+    "require-main-filename@2.0.0": {
+      "integrity": "sha512-NKN5kMDylKuldxYLSUfrbo5Tuzh4hd+2E8NPPX02mZtn1VuREQToYe/ZdlJy+J3uCpfaiGF05e7B8W0iXbQHmg=="
+    },
+    "set-blocking@2.0.0": {
+      "integrity": "sha512-KiKBS8AnWGEyLzofFfmvKwpdPzqiy16LvQfK3yv/fVH7Bj13/wl3JSR1J+rfgRE9q7xUJK4qvgS8raSOeLUehw=="
+    },
+    "string-width@2.1.1": {
+      "integrity": "sha512-nOqH59deCq9SRHlxq1Aw85Jnt4w6KvLKqWVik6oA9ZklXLNIOlqg4F2yrT1MVaTjAqvVwdfeZ7w7aCvJD7ugkw==",
+      "dependencies": [
+        "is-fullwidth-code-point@2.0.0",
+        "strip-ansi@4.0.0"
+      ]
+    },
+    "string-width@4.2.3": {
+      "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
+      "dependencies": [
+        "emoji-regex",
+        "is-fullwidth-code-point@3.0.0",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "strip-ansi@4.0.0": {
+      "integrity": "sha512-4XaJ2zQdCzROZDivEVIDPkcQn8LMFSa8kj8Gxb/Lnwzv9A8VctNZ+lfivC/sV3ivW8ElJTERXZoPBRrZKkNKow==",
+      "dependencies": [
+        "ansi-regex@3.0.1"
+      ]
+    },
+    "strip-ansi@6.0.1": {
+      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
+      "dependencies": [
+        "ansi-regex@5.0.1"
+      ]
+    },
+    "strip-final-newline@2.0.0": {
+      "integrity": "sha512-BrpvfNAE3dcvq7ll3xVumzjKjZQ5tI1sEUIKr3Uoks0XUl45St3FlatVqef9prk4jRDzhW6WZg+3bk93y6pLjA=="
+    },
+    "which-module@2.0.1": {
+      "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ=="
+    },
+    "wrap-ansi@6.2.0": {
+      "integrity": "sha512-r6lPcBGxZXlIcymEu7InxDMhdW0KDxpLgoFLcguasxCaJ/SOIZwINatK9KY/tf+ZrlywOKU0UDj3ATXUBfxJXA==",
+      "dependencies": [
+        "ansi-styles",
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "y18n@4.0.3": {
+      "integrity": "sha512-JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ=="
+    },
+    "yargs-parser@18.1.3": {
+      "integrity": "sha512-o50j0JeToy/4K6OZcaQmW6lyXXKhq7csREXcDwk2omFPJEwUNOVtJKvmDr9EI1fAJZUyZcRF7kxGBWmRXudrCQ==",
+      "dependencies": [
+        "camelcase",
+        "decamelize"
+      ]
+    },
+    "yargs@15.4.1": {
+      "integrity": "sha512-aePbxDmcYW++PaqBsJ+HYUFwCdv4LVvdnhBy78E57PIor8/OVvhMrADFFEDh8DHDFRv/O9i3lPhsENjO7QX0+A==",
+      "dependencies": [
+        "cliui",
+        "decamelize",
+        "find-up",
+        "get-caller-file",
+        "require-directory",
+        "require-main-filename",
+        "set-blocking",
+        "string-width@4.2.3",
+        "which-module",
+        "y18n",
+        "yargs-parser"
+      ]
+    }
+  },
+  "redirects": {
+    "https://unpkg.com/camelcase@8.0.0": "https://unpkg.com/camelcase@8.0.0/index.js"
+  },
+  "remote": {
+    "https://deno.land/x/case@2.2.0/camelCase.ts": "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+    "https://deno.land/x/case@2.2.0/constantCase.ts": "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+    "https://deno.land/x/case@2.2.0/dotCase.ts": "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+    "https://deno.land/x/case@2.2.0/headerCase.ts": "3f6c8ab2ab30a88147326bce28a00d1189ec98ab61c83ab72ce79e852afddc4a",
+    "https://deno.land/x/case@2.2.0/lowerCase.ts": "d75eb55cadfa589f9f2a973924a8a209054477d9574da669410f4d817ab25b41",
+    "https://deno.land/x/case@2.2.0/lowerFirstCase.ts": "b001efbf2d715b53d066b22cdbf8eda7f99aa7108e3d12fb02f80d499bae93d9",
+    "https://deno.land/x/case@2.2.0/mod.ts": "28b0b1329c7b18730799ac05627a433d9547c04b9bfb429116247c60edecd97b",
+    "https://deno.land/x/case@2.2.0/normalCase.ts": "085c8b6f9d69283c8b86f2e504d43278c2be8b7e56a3ed8d4a5f395e398bdc29",
+    "https://deno.land/x/case@2.2.0/paramCase.ts": "a234c9c17dfbaddee647b6571c2c90e8f6530123fed26c4546f4063d67c1609f",
+    "https://deno.land/x/case@2.2.0/pascalCase.ts": "4b3ef0a68173871a821d306d4067e8f72d42aeeef1eea6aeab30af6bfa3d7427",
+    "https://deno.land/x/case@2.2.0/pathCase.ts": "330a34b4df365b0291d8e36158235340131730aae6f6add66962ed2d0fbead4a",
+    "https://deno.land/x/case@2.2.0/sentenceCase.ts": "b312cef147a13b58ffdf3c36bf55b33aa8322c91f4aa9b32318f3911bb92327f",
+    "https://deno.land/x/case@2.2.0/snakeCase.ts": "e5ac1e08532ca397aa3150a0a3255d59f63a186d934e5094a8ffd24cbca7f955",
+    "https://deno.land/x/case@2.2.0/swapCase.ts": "bb03742fcf613f733890680ceca1b39b65ed290f36a317fcd47edd517c4e0e1e",
+    "https://deno.land/x/case@2.2.0/titleCase.ts": "c287131ea2c955e67cdd5cf604de96d31a8e2813305759922b9ed27e3be354e7",
+    "https://deno.land/x/case@2.2.0/types.ts": "8e2bd6edaa27c0d1972c0d5b76698564740f37b4d3787d58d1fb5f48de611e61",
+    "https://deno.land/x/case@2.2.0/upperCase.ts": "6cca267bb04d098bf4abf21e42e60c3e68ede89b12e525643c6b6eff3e10de34",
+    "https://deno.land/x/case@2.2.0/upperFirstCase.ts": "b964c2d8d3a85c78cd35f609135cbde99d84b9522a21470336b5af80a37facbd",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseRegexp.ts": "7d9ff02aad4ab6429eeab7c7353f7bcdd6cc5909a8bd3dda97918c8bbb7621ae",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseUpperRegexp.ts": "292de54a698370f90adcdf95727993d09888b7f33d17f72f8e54ba75f7791787",
+    "https://deno.land/x/case@2.2.0/vendor/nonWordRegexp.ts": "c1a052629a694144b48c66b0175a22a83f4d61cb40f4e45293fc5d6b123f927e",
+    "https://esm.sh/cowsay@1.6.0": "2c541d7ec5145f62de9a6d212ac3296bc62764bf05a733432cb27767b5789d73",
+    "https://esm.sh/cowsay@1.6.0/denonext/cowsay.mjs": "6a60bc4b36e75938414d665f84940db3e352b1972bfc3ba804611b31e68de560",
+    "https://unpkg.com/camelcase@8.0.0/index.js": "ea12d95acc429ade42eb9e143cffdbe8e981c3e252e13d978c1e07ccf06cc7d4"
+  },
+  "workspace": {
+    "dependencies": [
+      "jsr:@luca/cases@1.0.0",
+      "jsr:@std/cli@1.0.17",
+      "npm:cowsay@1.6.0"
+    ]
+  }
+}
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts b/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
new file mode 100644
index 000000000000..e972a4f81e77
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
@@ -0,0 +1,23 @@
+import { camelCase } from "@luca/cases";
+import { say } from "cowsay";
+import { say as say_esm } from "cowsay-esm";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+import camelCase2 from "camelcase";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+
+console.log(camelCase(say({ text: flags.text })));
+console.log(camelCase2(say({ text: flags.text })));
+console.log(pascalCase(say({ text: flags.text })));
+
+console.log(camelCase(say_esm({ text: flags.text })));
+console.log(camelCase2(say_esm({ text: flags.text })));
+console.log(pascalCase(say_esm({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/binaries/with-https/.gitignore b/pkgs/test/build-deno-package/binaries/with-https/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/with-https/deno.json b/pkgs/test/build-deno-package/binaries/with-https/deno.json
new file mode 100644
index 000000000000..b288ff494192
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https/deno.json
@@ -0,0 +1,14 @@
+{
+  "name": "say",
+  "tasks": {
+      "build": "deno run --allow-all main.ts"
+  },
+  "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17",
+      "cases": "https://deno.land/x/case@2.2.0/mod.ts",
+      "cowsay": "https://esm.sh/cowsay@1.6.0",
+      "camelcase": "https://unpkg.com/camelcase@8.0.0"
+  },
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/binaries/with-https/deno.lock b/pkgs/test/build-deno-package/binaries/with-https/deno.lock
new file mode 100644
index 000000000000..66dbb15cba36
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https/deno.lock
@@ -0,0 +1,50 @@
+{
+  "version": "5",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "redirects": {
+    "https://unpkg.com/camelcase@8.0.0": "https://unpkg.com/camelcase@8.0.0/index.js"
+  },
+  "remote": {
+    "https://deno.land/x/case@2.2.0/camelCase.ts": "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+    "https://deno.land/x/case@2.2.0/constantCase.ts": "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+    "https://deno.land/x/case@2.2.0/dotCase.ts": "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+    "https://deno.land/x/case@2.2.0/headerCase.ts": "3f6c8ab2ab30a88147326bce28a00d1189ec98ab61c83ab72ce79e852afddc4a",
+    "https://deno.land/x/case@2.2.0/lowerCase.ts": "d75eb55cadfa589f9f2a973924a8a209054477d9574da669410f4d817ab25b41",
+    "https://deno.land/x/case@2.2.0/lowerFirstCase.ts": "b001efbf2d715b53d066b22cdbf8eda7f99aa7108e3d12fb02f80d499bae93d9",
+    "https://deno.land/x/case@2.2.0/mod.ts": "28b0b1329c7b18730799ac05627a433d9547c04b9bfb429116247c60edecd97b",
+    "https://deno.land/x/case@2.2.0/normalCase.ts": "085c8b6f9d69283c8b86f2e504d43278c2be8b7e56a3ed8d4a5f395e398bdc29",
+    "https://deno.land/x/case@2.2.0/paramCase.ts": "a234c9c17dfbaddee647b6571c2c90e8f6530123fed26c4546f4063d67c1609f",
+    "https://deno.land/x/case@2.2.0/pascalCase.ts": "4b3ef0a68173871a821d306d4067e8f72d42aeeef1eea6aeab30af6bfa3d7427",
+    "https://deno.land/x/case@2.2.0/pathCase.ts": "330a34b4df365b0291d8e36158235340131730aae6f6add66962ed2d0fbead4a",
+    "https://deno.land/x/case@2.2.0/sentenceCase.ts": "b312cef147a13b58ffdf3c36bf55b33aa8322c91f4aa9b32318f3911bb92327f",
+    "https://deno.land/x/case@2.2.0/snakeCase.ts": "e5ac1e08532ca397aa3150a0a3255d59f63a186d934e5094a8ffd24cbca7f955",
+    "https://deno.land/x/case@2.2.0/swapCase.ts": "bb03742fcf613f733890680ceca1b39b65ed290f36a317fcd47edd517c4e0e1e",
+    "https://deno.land/x/case@2.2.0/titleCase.ts": "c287131ea2c955e67cdd5cf604de96d31a8e2813305759922b9ed27e3be354e7",
+    "https://deno.land/x/case@2.2.0/types.ts": "8e2bd6edaa27c0d1972c0d5b76698564740f37b4d3787d58d1fb5f48de611e61",
+    "https://deno.land/x/case@2.2.0/upperCase.ts": "6cca267bb04d098bf4abf21e42e60c3e68ede89b12e525643c6b6eff3e10de34",
+    "https://deno.land/x/case@2.2.0/upperFirstCase.ts": "b964c2d8d3a85c78cd35f609135cbde99d84b9522a21470336b5af80a37facbd",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseRegexp.ts": "7d9ff02aad4ab6429eeab7c7353f7bcdd6cc5909a8bd3dda97918c8bbb7621ae",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseUpperRegexp.ts": "292de54a698370f90adcdf95727993d09888b7f33d17f72f8e54ba75f7791787",
+    "https://deno.land/x/case@2.2.0/vendor/nonWordRegexp.ts": "c1a052629a694144b48c66b0175a22a83f4d61cb40f4e45293fc5d6b123f927e",
+    "https://esm.sh/cowsay@1.6.0": "2c541d7ec5145f62de9a6d212ac3296bc62764bf05a733432cb27767b5789d73",
+    "https://esm.sh/cowsay@1.6.0/denonext/cowsay.mjs": "6a60bc4b36e75938414d665f84940db3e352b1972bfc3ba804611b31e68de560",
+    "https://unpkg.com/camelcase@8.0.0/index.js": "ea12d95acc429ade42eb9e143cffdbe8e981c3e252e13d978c1e07ccf06cc7d4"
+  },
+  "workspace": {
+    "dependencies": [
+      "jsr:@luca/cases@1.0.0",
+      "jsr:@std/cli@1.0.17"
+    ]
+  }
+}
diff --git a/pkgs/test/build-deno-package/binaries/with-https/main.ts b/pkgs/test/build-deno-package/binaries/with-https/main.ts
new file mode 100644
index 000000000000..af30640cef2c
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https/main.ts
@@ -0,0 +1,18 @@
+import { camelCase } from "@luca/cases";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+import { say } from "cowsay";
+import camelCase2 from "camelcase";
+
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+console.log(camelCase(say({ text: flags.text })));
+console.log(camelCase2(say({ text: flags.text })));
+console.log(pascalCase(say({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/default.nix b/pkgs/test/build-deno-package/default.nix
new file mode 100644
index 000000000000..dd72e45292ce
--- /dev/null
+++ b/pkgs/test/build-deno-package/default.nix
@@ -0,0 +1,4 @@
+{ pkgs }:
+(pkgs.callPackage ./workspaces { })
+// (pkgs.callPackage ./binaries { })
+// (pkgs.callPackage ./external { })
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
new file mode 100644
index 000000000000..49a0614bc89f
--- /dev/null
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -0,0 +1,67 @@
+{ fetchFromGitHub, buildDenoPackage }:
+{
+  readma-cli-linux = buildDenoPackage rec {
+    pname = "readma-cli";
+    version = "2.11.0";
+    denoDepsHash = "sha256-yeLwWUwItusIf4eId/WELYe03fIa8yK72BouGTeRvQU=";
+    src = fetchFromGitHub {
+      owner = "elcoosp";
+      repo = "readma";
+      rev = "${version}";
+      hash = "sha256-FVQTn+r7Ztj02vNvqFZIRIsokWeo1tPfFYffK2tvxjA=";
+    };
+    denoInstallFlags = [
+      "--allow-scripts"
+      "--frozen"
+      "--cached-only"
+      "--entrypoint"
+      "./cli/mod.ts"
+    ];
+    binaryEntrypointPath = "./cli/mod.ts";
+    targetSystem = "x86_64-linux";
+  };
+  fresh-init-cli-linux = buildDenoPackage {
+    pname = "fresh-init-cli";
+    version = "";
+    denoDepsHash = "sha256-tHXBYYbUCVFNdwx2gldFBh9ZtibI/2kAP3XFOLDQkyw=";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "fresh";
+      rev = "c7c341b695bad8d0f3e3575e5fa9c82e0fa28bd4";
+      hash = "sha256-bC4akr4Wt4sRqGkgjNuXztW8Q6YBLBsbuIOhsXH8NQU=";
+    };
+    denoWorkspacePath = "./init";
+    binaryEntrypointPath = "./src/mod.ts";
+    targetSystem = "x86_64-linux";
+  };
+  invidious-companion-cli-linux = buildDenoPackage {
+    pname = "invidious-companion-cli";
+    version = "";
+    denoDepsHash = "sha256-BEC3Ztu0xwAXnTfD5tjqWc5nkcGm6GW2OmECqOvo8Is=";
+    src = fetchFromGitHub {
+      owner = "iv-org";
+      repo = "invidious-companion";
+      rev = "a34c27ff63e51f9e3adc0e8647cd12382f8f1ffe";
+      hash = "sha256-/S8F7G8li12k0objsdFuh+mle6p2mk8zNUUCrG9hgns=";
+    };
+    binaryEntrypointPath = "src/main.ts";
+    denoCompileFlags = [
+      "--include=./src/lib/helpers/youtubePlayerReq.ts"
+      "--include=./src/lib/helpers/getFetchClient.ts"
+      "--allow-import=github.com:443,jsr.io:443,cdn.jsdelivr.net:443,esm.sh:443,deno.land:443"
+      "--allow-net"
+      "--allow-env"
+      "--allow-read"
+      "--allow-sys=hostname"
+      "--allow-write=/var/tmp/youtubei.js"
+    ];
+    denoInstallFlags = [
+      "--allow-scripts"
+      "--frozen"
+      "--cached-only"
+      "--entrypoint"
+      "src/main.ts"
+    ];
+    targetSystem = "x86_64-linux";
+  };
+}
diff --git a/pkgs/test/build-deno-package/shell.nix b/pkgs/test/build-deno-package/shell.nix
new file mode 100644
index 000000000000..4f34fa2db640
--- /dev/null
+++ b/pkgs/test/build-deno-package/shell.nix
@@ -0,0 +1,9 @@
+let
+  pkgs = import ../../../default.nix { };
+in
+pkgs.mkShell {
+  buildInputs = [ pkgs.deno ];
+  DENO_DIR = "./.deno";
+
+  shellHook = '''';
+}
diff --git a/pkgs/test/build-deno-package/workspaces/.gitignore b/pkgs/test/build-deno-package/workspaces/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/workspaces/default.nix b/pkgs/test/build-deno-package/workspaces/default.nix
new file mode 100644
index 000000000000..3d751cc6d248
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/default.nix
@@ -0,0 +1,41 @@
+{ nix-gitignore, buildDenoPackage }:
+rec {
+  sub1 = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub1";
+    version = "0.1.0";
+    denoDepsHash = "sha256-/Ye62fygYPHwoB663YcXTywdl51ZIZpPqF8GiFB7/A0=";
+    src = nix-gitignore.gitignoreSource [ ] ./.;
+    denoWorkspacePath = "./sub1";
+    extraTaskFlags = [
+      "--text"
+      "sub1"
+    ];
+    denoTaskSuffix = ">out.txt";
+
+    installPhase = ''
+      cp out.txt $out
+    '';
+  };
+  sub2 = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub2";
+    version = "0.1.0";
+    inherit (sub1) denoDeps src;
+    denoWorkspacePath = "./sub2";
+    extraTaskFlags = [
+      "--text"
+      "sub2"
+    ];
+    denoTaskSuffix = ">out.txt";
+    installPhase = ''
+      cp out.txt $out
+    '';
+  };
+  sub1Binary = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub1-binary";
+    version = "0.1.0";
+    inherit (sub1) denoDeps src;
+    denoWorkspacePath = "./sub1";
+    binaryEntrypointPath = "./main.ts";
+    denoCompileFlags = [ "--allow-import=unpkg.com:443,jsr.io:443,deno.land:443,esm.sh:443" ];
+  };
+}
diff --git a/pkgs/test/build-deno-package/workspaces/deno.json b/pkgs/test/build-deno-package/workspaces/deno.json
new file mode 100644
index 000000000000..86437ea04197
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/deno.json
@@ -0,0 +1,7 @@
+{
+  "workspace":[
+    "./sub1",
+    "./sub2"
+  ],
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/workspaces/deno.lock b/pkgs/test/build-deno-package/workspaces/deno.lock
new file mode 100644
index 000000000000..c514998e4295
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/deno.lock
@@ -0,0 +1,231 @@
+{
+  "version": "5",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17",
+    "npm:cowsay@1.6.0": "1.6.0"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "npm": {
+    "ansi-regex@3.0.1": {
+      "integrity": "sha512-+O9Jct8wf++lXxxFc4hc8LsjaSq0HFzzL7cVsw8pRDIPdjKD2mT4ytDZlLuSBZ4cLKZFXIrMGO7DbQCtMJJMKw=="
+    },
+    "ansi-regex@5.0.1": {
+      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ=="
+    },
+    "ansi-styles@4.3.0": {
+      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg==",
+      "dependencies": [
+        "color-convert"
+      ]
+    },
+    "camelcase@5.3.1": {
+      "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg=="
+    },
+    "cliui@6.0.0": {
+      "integrity": "sha512-t6wbgtoCXvAzst7QgXxJYqPt0usEfbgQdftEPbLL/cvv6HPE5VgvqCuAIDR0NgU52ds6rFwqrgakNLrHEjCbrQ==",
+      "dependencies": [
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1",
+        "wrap-ansi"
+      ]
+    },
+    "color-convert@2.0.1": {
+      "integrity": "sha512-RRECPsj7iu/xb5oKYcsFHSppFNnsj/52OVTRKb4zP5onXwVF3zVmmToNcOfGC+CRDpfK/U584fMg38ZHCaElKQ==",
+      "dependencies": [
+        "color-name"
+      ]
+    },
+    "color-name@1.1.4": {
+      "integrity": "sha512-dOy+3AuW3a2wNbZHIuMZpTcgjGuLU/uBL/ubcZF9OXbDo8ff4O8yVp5Bf0efS8uEoYo5q4Fx7dY9OgQGXgAsQA=="
+    },
+    "cowsay@1.6.0": {
+      "integrity": "sha512-8C4H1jdrgNusTQr3Yu4SCm+ZKsAlDFbpa0KS0Z3im8ueag+9pGOf3CrioruvmeaW/A5oqg9L0ar6qeftAh03jw==",
+      "dependencies": [
+        "get-stdin",
+        "string-width@2.1.1",
+        "strip-final-newline",
+        "yargs"
+      ],
+      "bin": true
+    },
+    "decamelize@1.2.0": {
+      "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA=="
+    },
+    "emoji-regex@8.0.0": {
+      "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A=="
+    },
+    "find-up@4.1.0": {
+      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw==",
+      "dependencies": [
+        "locate-path",
+        "path-exists"
+      ]
+    },
+    "get-caller-file@2.0.5": {
+      "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg=="
+    },
+    "get-stdin@8.0.0": {
+      "integrity": "sha512-sY22aA6xchAzprjyqmSEQv4UbAAzRN0L2dQB0NlN5acTTK9Don6nhoc3eAbUnpZiCANAMfd/+40kVdKfFygohg=="
+    },
+    "is-fullwidth-code-point@2.0.0": {
+      "integrity": "sha512-VHskAKYM8RfSFXwee5t5cbN5PZeq1Wrh6qd5bkyiXIf6UQcN6w/A0eXM9r6t8d+GYOh+o6ZhiEnb88LN/Y8m2w=="
+    },
+    "is-fullwidth-code-point@3.0.0": {
+      "integrity": "sha512-zymm5+u+sCsSWyD9qNaejV3DFvhCKclKdizYaJUuHA83RLjb7nSuGnddCHGv0hk+KY7BMAlsWeK4Ueg6EV6XQg=="
+    },
+    "locate-path@5.0.0": {
+      "integrity": "sha512-t7hw9pI+WvuwNJXwk5zVHpyhIqzg2qTlklJOf0mVxGSbe3Fp2VieZcduNYjaLDoy6p9uGpQEGWG87WpMKlNq8g==",
+      "dependencies": [
+        "p-locate"
+      ]
+    },
+    "p-limit@2.3.0": {
+      "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
+      "dependencies": [
+        "p-try"
+      ]
+    },
+    "p-locate@4.1.0": {
+      "integrity": "sha512-R79ZZ/0wAxKGu3oYMlz8jy/kbhsNrS7SKZ7PxEHBgJ5+F2mtFW2fK2cOtBh1cHYkQsbzFV7I+EoRKe6Yt0oK7A==",
+      "dependencies": [
+        "p-limit"
+      ]
+    },
+    "p-try@2.2.0": {
+      "integrity": "sha512-R4nPAVTAU0B9D35/Gk3uJf/7XYbQcyohSKdvAxIRSNghFl4e71hVoGnBNQz9cWaXxO2I10KTC+3jMdvvoKw6dQ=="
+    },
+    "path-exists@4.0.0": {
+      "integrity": "sha512-ak9Qy5Q7jYb2Wwcey5Fpvg2KoAc/ZIhLSLOSBmRmygPsGwkVVt0fZa0qrtMz+m6tJTAHfZQ8FnmB4MG4LWy7/w=="
+    },
+    "require-directory@2.1.1": {
+      "integrity": "sha512-fGxEI7+wsG9xrvdjsrlmL22OMTTiHRwAMroiEeMgq8gzoLC/PQr7RsRDSTLUg/bZAZtF+TVIkHc6/4RIKrui+Q=="
+    },
+    "require-main-filename@2.0.0": {
+      "integrity": "sha512-NKN5kMDylKuldxYLSUfrbo5Tuzh4hd+2E8NPPX02mZtn1VuREQToYe/ZdlJy+J3uCpfaiGF05e7B8W0iXbQHmg=="
+    },
+    "set-blocking@2.0.0": {
+      "integrity": "sha512-KiKBS8AnWGEyLzofFfmvKwpdPzqiy16LvQfK3yv/fVH7Bj13/wl3JSR1J+rfgRE9q7xUJK4qvgS8raSOeLUehw=="
+    },
+    "string-width@2.1.1": {
+      "integrity": "sha512-nOqH59deCq9SRHlxq1Aw85Jnt4w6KvLKqWVik6oA9ZklXLNIOlqg4F2yrT1MVaTjAqvVwdfeZ7w7aCvJD7ugkw==",
+      "dependencies": [
+        "is-fullwidth-code-point@2.0.0",
+        "strip-ansi@4.0.0"
+      ]
+    },
+    "string-width@4.2.3": {
+      "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
+      "dependencies": [
+        "emoji-regex",
+        "is-fullwidth-code-point@3.0.0",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "strip-ansi@4.0.0": {
+      "integrity": "sha512-4XaJ2zQdCzROZDivEVIDPkcQn8LMFSa8kj8Gxb/Lnwzv9A8VctNZ+lfivC/sV3ivW8ElJTERXZoPBRrZKkNKow==",
+      "dependencies": [
+        "ansi-regex@3.0.1"
+      ]
+    },
+    "strip-ansi@6.0.1": {
+      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
+      "dependencies": [
+        "ansi-regex@5.0.1"
+      ]
+    },
+    "strip-final-newline@2.0.0": {
+      "integrity": "sha512-BrpvfNAE3dcvq7ll3xVumzjKjZQ5tI1sEUIKr3Uoks0XUl45St3FlatVqef9prk4jRDzhW6WZg+3bk93y6pLjA=="
+    },
+    "which-module@2.0.1": {
+      "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ=="
+    },
+    "wrap-ansi@6.2.0": {
+      "integrity": "sha512-r6lPcBGxZXlIcymEu7InxDMhdW0KDxpLgoFLcguasxCaJ/SOIZwINatK9KY/tf+ZrlywOKU0UDj3ATXUBfxJXA==",
+      "dependencies": [
+        "ansi-styles",
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "y18n@4.0.3": {
+      "integrity": "sha512-JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ=="
+    },
+    "yargs-parser@18.1.3": {
+      "integrity": "sha512-o50j0JeToy/4K6OZcaQmW6lyXXKhq7csREXcDwk2omFPJEwUNOVtJKvmDr9EI1fAJZUyZcRF7kxGBWmRXudrCQ==",
+      "dependencies": [
+        "camelcase",
+        "decamelize"
+      ]
+    },
+    "yargs@15.4.1": {
+      "integrity": "sha512-aePbxDmcYW++PaqBsJ+HYUFwCdv4LVvdnhBy78E57PIor8/OVvhMrADFFEDh8DHDFRv/O9i3lPhsENjO7QX0+A==",
+      "dependencies": [
+        "cliui",
+        "decamelize",
+        "find-up",
+        "get-caller-file",
+        "require-directory",
+        "require-main-filename",
+        "set-blocking",
+        "string-width@4.2.3",
+        "which-module",
+        "y18n",
+        "yargs-parser"
+      ]
+    }
+  },
+  "redirects": {
+    "https://unpkg.com/camelcase@8.0.0": "https://unpkg.com/camelcase@8.0.0/index.js"
+  },
+  "remote": {
+    "https://deno.land/x/case@2.2.0/camelCase.ts": "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+    "https://deno.land/x/case@2.2.0/constantCase.ts": "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+    "https://deno.land/x/case@2.2.0/dotCase.ts": "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+    "https://deno.land/x/case@2.2.0/headerCase.ts": "3f6c8ab2ab30a88147326bce28a00d1189ec98ab61c83ab72ce79e852afddc4a",
+    "https://deno.land/x/case@2.2.0/lowerCase.ts": "d75eb55cadfa589f9f2a973924a8a209054477d9574da669410f4d817ab25b41",
+    "https://deno.land/x/case@2.2.0/lowerFirstCase.ts": "b001efbf2d715b53d066b22cdbf8eda7f99aa7108e3d12fb02f80d499bae93d9",
+    "https://deno.land/x/case@2.2.0/mod.ts": "28b0b1329c7b18730799ac05627a433d9547c04b9bfb429116247c60edecd97b",
+    "https://deno.land/x/case@2.2.0/normalCase.ts": "085c8b6f9d69283c8b86f2e504d43278c2be8b7e56a3ed8d4a5f395e398bdc29",
+    "https://deno.land/x/case@2.2.0/paramCase.ts": "a234c9c17dfbaddee647b6571c2c90e8f6530123fed26c4546f4063d67c1609f",
+    "https://deno.land/x/case@2.2.0/pascalCase.ts": "4b3ef0a68173871a821d306d4067e8f72d42aeeef1eea6aeab30af6bfa3d7427",
+    "https://deno.land/x/case@2.2.0/pathCase.ts": "330a34b4df365b0291d8e36158235340131730aae6f6add66962ed2d0fbead4a",
+    "https://deno.land/x/case@2.2.0/sentenceCase.ts": "b312cef147a13b58ffdf3c36bf55b33aa8322c91f4aa9b32318f3911bb92327f",
+    "https://deno.land/x/case@2.2.0/snakeCase.ts": "e5ac1e08532ca397aa3150a0a3255d59f63a186d934e5094a8ffd24cbca7f955",
+    "https://deno.land/x/case@2.2.0/swapCase.ts": "bb03742fcf613f733890680ceca1b39b65ed290f36a317fcd47edd517c4e0e1e",
+    "https://deno.land/x/case@2.2.0/titleCase.ts": "c287131ea2c955e67cdd5cf604de96d31a8e2813305759922b9ed27e3be354e7",
+    "https://deno.land/x/case@2.2.0/types.ts": "8e2bd6edaa27c0d1972c0d5b76698564740f37b4d3787d58d1fb5f48de611e61",
+    "https://deno.land/x/case@2.2.0/upperCase.ts": "6cca267bb04d098bf4abf21e42e60c3e68ede89b12e525643c6b6eff3e10de34",
+    "https://deno.land/x/case@2.2.0/upperFirstCase.ts": "b964c2d8d3a85c78cd35f609135cbde99d84b9522a21470336b5af80a37facbd",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseRegexp.ts": "7d9ff02aad4ab6429eeab7c7353f7bcdd6cc5909a8bd3dda97918c8bbb7621ae",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseUpperRegexp.ts": "292de54a698370f90adcdf95727993d09888b7f33d17f72f8e54ba75f7791787",
+    "https://deno.land/x/case@2.2.0/vendor/nonWordRegexp.ts": "c1a052629a694144b48c66b0175a22a83f4d61cb40f4e45293fc5d6b123f927e",
+    "https://esm.sh/cowsay@1.6.0": "2c541d7ec5145f62de9a6d212ac3296bc62764bf05a733432cb27767b5789d73",
+    "https://esm.sh/cowsay@1.6.0/denonext/cowsay.mjs": "6a60bc4b36e75938414d665f84940db3e352b1972bfc3ba804611b31e68de560",
+    "https://unpkg.com/camelcase@8.0.0/index.js": "ea12d95acc429ade42eb9e143cffdbe8e981c3e252e13d978c1e07ccf06cc7d4"
+  },
+  "workspace": {
+    "members": {
+      "sub1": {
+        "dependencies": [
+          "jsr:@luca/cases@1.0.0",
+          "jsr:@std/cli@1.0.17",
+          "npm:cowsay@1.6.0"
+        ]
+      },
+      "sub2": {
+        "dependencies": [
+          "jsr:@luca/cases@1.0.0",
+          "jsr:@std/cli@1.0.17"
+        ]
+      }
+    }
+  }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub1/deno.json b/pkgs/test/build-deno-package/workspaces/sub1/deno.json
new file mode 100644
index 000000000000..f59481dfa95e
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub1/deno.json
@@ -0,0 +1,13 @@
+{
+    "tasks": {
+        "build": "deno run --allow-all main.ts"
+    },
+    "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17",
+      "cases": "https://deno.land/x/case@2.2.0/mod.ts",
+      "cowsay": "https://esm.sh/cowsay@1.6.0",
+      "camelcase": "https://unpkg.com/camelcase@8.0.0",
+      "cowsay": "npm:cowsay@1.6.0"
+    }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub1/main.ts b/pkgs/test/build-deno-package/workspaces/sub1/main.ts
new file mode 100644
index 000000000000..9bb679c18114
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub1/main.ts
@@ -0,0 +1,18 @@
+import { camelCase } from "@luca/cases";
+import { say } from "cowsay";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+import camelCase2 from "camelcase";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+
+console.log(camelCase(say({ text: flags.text })));
+console.log(camelCase2(say({ text: flags.text })));
+console.log(pascalCase(say({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/workspaces/sub2/deno.json b/pkgs/test/build-deno-package/workspaces/sub2/deno.json
new file mode 100644
index 000000000000..212d340377ad
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub2/deno.json
@@ -0,0 +1,13 @@
+{
+    "tasks": {
+        "build": "deno run --allow-all main.ts"
+    },
+    "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17",
+      "cases": "https://deno.land/x/case@2.2.0/mod.ts",
+      "cowsay": "https://esm.sh/cowsay@1.6.0",
+      "camelcase": "https://unpkg.com/camelcase@8.0.0",
+      "cowsay-esm": "https://esm.sh/cowsay@1.6.0"
+    }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub2/main.ts b/pkgs/test/build-deno-package/workspaces/sub2/main.ts
new file mode 100644
index 000000000000..aa0571812dfa
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub2/main.ts
@@ -0,0 +1,18 @@
+import { camelCase } from "@luca/cases";
+import { say as say_esm } from "cowsay-esm";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+import camelCase2 from "camelcase";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+
+console.log(camelCase(say_esm({ text: flags.text })));
+console.log(camelCase2(say_esm({ text: flags.text })));
+console.log(pascalCase(say_esm({ text: flags.text })));
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index fe6f9eb43852..cf6b6628847c 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -224,4 +224,6 @@ with pkgs;
   build-environment-info = callPackage ./build-environment-info { };
 
   rust-hooks = recurseIntoAttrs (callPackages ../build-support/rust/hooks/test { });
+
+  build-deno-package = callPackage ./build-deno-package { };
 }
