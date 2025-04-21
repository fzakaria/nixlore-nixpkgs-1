From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Append PATH in wrapper script
Date: Mon, 21 Apr 2025 23:51:49 +0000
Message-ID: <400665.rc2053123384@nixpkgs.nixlore.dev>
In-Reply-To: <400665.patch.4b3686a2c015@nixpkgs.nixlore.dev>
References: <400665@nixpkgs.nixlore.dev> <400665.patch.4b3686a2c015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400665#discussion_r2053123384
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -169,6 +169,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
>              (load "$emacs/share/emacs/site-lisp/site-start"))
>            ;; "$out/share/emacs/site-lisp" is added to load-path in wrapper.sh
>            ;; "$out/share/emacs/native-lisp" is added to native-comp-eln-load-path in wrapper.sh
> +          (setenv "PATH" (concat "$out/bin:" (getenv "PATH"))) ; some packages blindly overwrite exec-path with $PATH

Thanks for your contribution!

~~Could you give me a specific example what issue "some packages blindly overwriting exec-path with $PATH" causes (ideally with a minimal reproducible example) so that we can understand the issue to be fixed better?  You mentioned Doom and envrc.  Many users, including myself, use envrc and there is no issue.~~

EDIT: I reproduced the issue locally.  I will try to understand the issue later.
