From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My Emacs installation emits a warning
Date: Sun, 26 May 2024 17:40:51 +0000
Message-ID: <314602.c2132296249@nixpkgs.nixlore.dev>
In-Reply-To: <314602@nixpkgs.nixlore.dev>
References: <314602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314602#issuecomment-2132296249
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because setup.el [deprecated passing a map to `:bind-into`](https://git.sr.ht/~pkal/setup/commit/30c03935774e7c34cc4de87dcf1f88ea09c190a1)

I believe you can fix it in your configuration with:
```diff
--- a/home-configs/anderson/emacs/profiles/dumped/2024-03-29/org-literate/configuracao.org
+++ b/home-configs/anderson/emacs/profiles/dumped/2024-03-29/org-literate/configuracao.org
@@ -1150,7 +1150,7 @@ maps)= [fn:lnk-yt-gojOZ3k1mmk]
 
   (setup vertico
     (:if-package vertico)
-    (:bind-into minibuffer-mode-map
+    (:bind-into minibuffer
      "C-l" #'vertico-directory-delete-word
      "M-g" #'vertico-multiform-grid
      "M-q" #'vertico-multiform-flat
@@ -1184,7 +1184,7 @@ maps)= [fn:lnk-yt-gojOZ3k1mmk]
      [remap repeat-complex-command] #'consult-complex-command
      ;; Remaps for `Info-mode'.
      [remap Info-search] #'consult-info)
-    (:bind-into isearch-mode-map
+    (:bind-into isearch
       "TAB" #'consult-line))
 
   (global-unset-key (kbd "<insert>"))
```
