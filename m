From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Tue, 17 Sep 2024 02:34:52 +0000
Message-ID: <335779.c2354387607@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#issuecomment-2354387607
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are pinning the Git commit so it must be something else – either the Nautilus version changed after you made the PR (not likely since it was [last updated](https://github.com/NixOS/nixpkgs/commit/ca3b765cfbb69f5324ce07266ad471522c7423bb) 4 months ago) or the patch generation is non-deterministic.

You are absolutely right! Sorry for missing this...

> Try going back to the previous version and compare the patch output with the original hash against the one you get if you set a new hash (set the hash to an empty string and then let Nix tell you the new hash).

I did this and indeed, the issue lies in the git version embedded in the patch:
```diff
--- a/rihisznd4n0fmr7gkpylz0h7igjvl4n3-nautilus-typeahead-46.1-1.patch
+++ b/1skpjbnw3zlm2pahhisa8a4nkvz08pb9-nautilus-typeahead-46.1-1.patch
@@ -54,7 +54,7 @@ index f2fbd8dcf..b5e8be9eb 100644
  
      nautilus_window_slot_set_loading (self, FALSE);
 -- 
-2.45.2
+2.46.0
 
 
 From afd5453a72e2a3d1a71a4c0e9e9d27d08961d26d Mon Sep 17 00:00:00 2001
@@ -384,7 +384,7 @@ index 671fd7081..2d815ab95 100644
          </child>
          <child>
 -- 
-2.45.2
+2.46.0
 
 
 From 2a8e9ca50fb03f80751b83ab7ea08d7dfc77787a Mon Sep 17 00:00:00 2001
@@ -446,7 +446,7 @@ index 1050bd8d9..f2700c07a 100644
       * UI, specifically when the toolbar adds or removes it */
      g_object_ref_sink (self->query_editor);
 -- 
-2.45.2
+2.46.0
 
 
 From f5f593bf36c41756a29d5112a10cf7ec70b8eafb Mon Sep 17 00:00:00 2001
@@ -480,5 +480,5 @@ index 0f6b5eff9..eb57a4bf8 100644
      nautilus_application_set_accelerator (app, "win.go-starred", "Favorites");
      nautilus_application_set_accelerator (app, "win.tab-move-left", "<shift><control>Page_Up");
 -- 
-2.45.2
+2.46.0
```
`fetchpatch` would have taken care of this but we cannot use it for local patches... I will try to find a more robust & reproducible version of `git format-patch`, ~~for now I will mark this PR as draft~~. Update: I have pushed a new commit with `git format-patch --no-signature` which should mitigate this issue.
