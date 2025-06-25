From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbake: init at 1.2.4
Date: Wed, 25 Jun 2025 20:48:54 +0000
Message-ID: <419994.r2959620515@nixpkgs.nixlore.dev>
In-Reply-To: <419994@nixpkgs.nixlore.dev>
References: <419994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419994#pullrequestreview-2959620515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`tag` is a keyword parameter passed into `fetchFromGitHub` not a accessible attr.

```diff
diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
index 9265500857d7..6a233a72d87c 100644
--- a/pkgs/by-name/mb/mbake/package.nix
+++ b/pkgs/by-name/mb/mbake/package.nix
@@ -33,7 +33,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Makefile formatter and linter";
     homepage = "https://github.com/EbodShojaei/bake";
-    changelog = "https://github.com/EbodShojaei/bake/releases/tag/${src.tag}";
+    changelog = "https://github.com/EbodShojaei/bake/releases/tag/v${version}";
     license = lib.licenses.mit;
     mainProgram = "mbake";
     maintainers = [ lib.maintainers.amadejkastelic ];
```
