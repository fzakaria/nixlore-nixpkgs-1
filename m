From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.copilot: bump and fix
Date: Thu, 02 Jan 2025 17:40:53 +0000
Message-ID: <370235.rc1901111550@nixpkgs.nixlore.dev>
In-Reply-To: <370235.patch.46646c300383@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev> <370235.patch.46646c300383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235#discussion_r1901111550
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/copilot.el
> +@@ -132,8 +132,7 @@ (defcustom copilot-indentation-alist
> + (defconst copilot-server-package-name "copilot-node-server"
> +   "The name of the package to install copilot server.")
> + 
> +-(defcustom copilot-install-dir (expand-file-name
> +-                                (locate-user-emacs-file (f-join ".cache" "copilot")))
> ++(defcustom copilot-install-dir @copilot-node-server@

```suggestion
+(defcustom copilot-install-dir "@copilot-node-server@"
```

needed by my `replaceVars` suggestion
