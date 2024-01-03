From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-melpa: try to fix some compatiblility issues on cl-lib and url-retrive.
Date: Wed, 03 Jan 2024 09:39:33 +0000
Message-ID: <277455.rc1440245032@nixpkgs.nixlore.dev>
In-Reply-To: <277455.patch.2e2097cb9668@nixpkgs.nixlore.dev>
References: <277455@nixpkgs.nixlore.dev> <277455.patch.2e2097cb9668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277455#discussion_r1440245032
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el b/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
> @@ -257,10 +257,8 @@ return Promise to resolve in that process."
>        url (lambda (status)
>              (funcall resolve (condition-case err
>                                   (progn
> -                                   (goto-char (point-min))
> -                                   (search-forward "\n\n")
> -                                   (message (buffer-substring (point-min) (point)))
> -                                   (delete-region (point-min) (point))
> +                                   (message "%S" (url-http-parse-headers))

`(url-http-parse-headers)` returns `t` or `nil`.  Logging only `t` or `nil` seems a bit meaningless to me.
