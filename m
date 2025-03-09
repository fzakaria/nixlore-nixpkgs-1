From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamrip: 2.0.5 -> 2.0.5-unstable-2025-01-05
Date: Sun, 09 Mar 2025 20:24:45 +0000
Message-ID: <388446.c2709051685@nixpkgs.nixlore.dev>
In-Reply-To: <388446@nixpkgs.nixlore.dev>
References: <388446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388446#issuecomment-2709051685
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! There is some odd mix of changes between the commits, each having changes inconsistent with the name of the commit. Also, I just checked with [`nixfmt-rfc-style`](https://github.com/NixOS/nixfmt), and there is no need to remove the spaces around the maintainer's name. I think a single commit with the following set of changes is enough:

```patch
diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index 5f264606e8a4..e8ea27bf7348 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -6,16 +6,16 @@
   ffmpeg,
 }:

-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "streamrip";
-  version = "2.0.5";
+  version = "2.0.5-unstable-2025-01-05";
   pyproject = true;

   src = fetchFromGitHub {
     owner = "nathom";
     repo = "streamrip";
-    rev = "v${version}";
-    hash = "sha256-KwMt89lOPGt6nX7ywliG/iAJ1WnG0CRPwhAVlPR85q0=";
+    rev = "45252651eceeee73b734452ae4e0a9e26de55ca0";
+    hash = "sha256-wd5H4eJMIj6SiURkpmwHdyIEMF1cytzBtGtaZgVc/+Q=";
   };

   patches = [
```
