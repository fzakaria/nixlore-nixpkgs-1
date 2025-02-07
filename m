From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedpyright: 1.23.1 -> 1.26.0; add misilelab to maintainers
Date: Fri, 07 Feb 2025 21:43:57 +0000
Message-ID: <371176.c2644185000@nixpkgs.nixlore.dev>
In-Reply-To: <371176@nixpkgs.nixlore.dev>
References: <371176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371176#issuecomment-2644185000
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This succeeds when I build basedpyright on this branch directly, but not with nixpkgs-review. I believe this need to be rebased on master.

Exactly. After rebasing, I experienced the same errors raised in the issue.

Deleting the dangling symlinks removes the error. Here is the patch to delete the dangling links:

```diff
diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 90f1e12568db..17435652148d 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -44,6 +44,8 @@ buildNpmPackage rec {
   postInstall = ''
     mv "$out/bin/pyright" "$out/bin/basedpyright"
     mv "$out/bin/pyright-langserver" "$out/bin/basedpyright-langserver"
+    # Remove dangling symlinks created during installation (remove -delete to just see the files, or -print '%l\n' to see the target
+    find -L $out -type l -print -delete
   '';
```

The test inside `passthru.tests` pass, and the language server still works:

![satty-20250207-22:39:12](https://github.com/user-attachments/assets/bc552e8b-0ffe-4cb3-b9aa-80b037da530d)

So I don't believe functionality is broken as far as I can tell. If somebody with VSCode can verify, I'd be grateful. I see some mentions of vscode in the dangling symlink list, so maybe the extension doesn't work with vscode now?
