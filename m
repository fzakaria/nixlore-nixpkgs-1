From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow wrapped emacs to execute itself again
Date: Fri, 06 Dec 2024 04:59:19 +0000
Message-ID: <361145.rc1872606479@nixpkgs.nixlore.dev>
In-Reply-To: <361145.patch.5f9cbf9898b8@nixpkgs.nixlore.dev>
References: <361145@nixpkgs.nixlore.dev> <361145.patch.5f9cbf9898b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361145#discussion_r1872606479
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -39,6 +39,16 @@ least specific (the system profile)"
>        (setenv "EMACSNATIVELOADPATH" (when new-env-list
>                                  (mapconcat 'identity new-env-list ":"))))))
>  
> +(let ((wrapper-invocation-directory (getenv "emacsWithPackages_invocationDirectory")))
> +  (when wrapper-invocation-directory
> +    (setq invocation-directory wrapper-invocation-directory)

```suggestion
    (setq invocation-directory (file-name-as-directory wrapper-invocation-directory))
```

There are [usages] in Emacs needing the suffix `/` of `invocation-directory`.

[usages]: https://github.com/emacs-mirror/emacs/blob/ed1d691184df4b50da6b8e1a207e9ccd88aa9ffb/lisp/progmodes/idlwave.el#L4249
