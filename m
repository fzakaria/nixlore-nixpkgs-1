From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sat, 22 Nov 2025 10:51:08 +0000
Message-ID: <422272.c3566506435@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3566506435
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have a local change I used while diagnosing the breakages from an experiment with doing unrestricted recursion that looks like:
```diff
Commit ID: cc6dd6b7351e15a8f5632a8b0e866442a5e6bcf9
Change ID: lvoxlxrlvmlutzrrmwznsooxxlnnsmpy
Author   : Lily Ballard <lily@ballards.net> (2025-07-07 00:57:49)
Committer: Lily Ballard <lily@ballards.net> (2025-11-20 20:22:51)

    WIP: add error contexts

diff --git a/lib/modules.nix b/lib/modules.nix
index e545f9c970..72637d45ec 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1395,7 +1395,7 @@
   # TODO: Merge this into mergeOptionDecls
   fixupOptionType =
     loc: opt:
-    if opt.type.getSubModules or null == null then
+    if builtins.addErrorContext "while evaluating the option at ${showOption loc}" (opt.type.getSubModules or null) == null then
       opt // { type = opt.type or types.unspecified; }
     else
       opt
diff --git a/lib/options.nix b/lib/options.nix
index b1db6ff76e..89a8643a45 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -598,7 +598,7 @@
           let
             ss = opt.type.getSubOptions opt.loc;
           in
-          if ss != { } then optionAttrSetToDocList' opt.loc ss else [ ];
+          if ss != { } then builtins.addErrorContext "while evaluating the option at ${showOption opt.loc}" (optionAttrSetToDocList' opt.loc ss) else [ ];
         subOptionsVisible = if isBool visible then visible else visible == "transparent";
       in
       # To find infinite recursion in NixOS option docs:
```
I could just pull that into this PR. I don't know how cheap `builtins.addErrorContext` is so I don't know if this change will have performance implications (I'd want to try timing the manual build to see if that changes, but it's too awkward to do that since I'm on darwin and the `--rebuild` flag doesn't seem to work with remote builders).
