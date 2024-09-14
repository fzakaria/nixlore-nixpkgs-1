From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Sat, 14 Sep 2024 01:58:21 +0000
Message-ID: <341656.rc1759640704@nixpkgs.nixlore.dev>
In-Reply-To: <341656.r2304349174@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.r2304349174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1759640704
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/native-comp-driver-options-30.patch b/pkgs/applications/editors/emacs/native-comp-driver-options-30.patch
> @@ -0,0 +1,16 @@
> [...]
> + 
> + (defcustom native-comp-driver-options
> +-  (cond ((eq system-type 'darwin) '("-Wl,-w"))
> +-        ((eq system-type 'cygwin) '("-Wl,-dynamicbase")))
> ++  (append
> ++   (cond ((eq system-type 'darwin) '("-Wl,-w"))
> ++         ((eq system-type 'cygwin) '("-Wl,-dynamicbase")))
> ++   '(@backendPath@)) ;;;; Added by NixOS

```suggestion
+   '(@backendPath@)) ;; Added by Nixpkgs
```
