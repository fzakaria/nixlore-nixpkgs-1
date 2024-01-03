From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-melpa: try to fix some compatiblility issues on cl-lib and url-retrive.
Date: Wed, 03 Jan 2024 10:53:51 +0000
Message-ID: <277455.rc1440317720@nixpkgs.nixlore.dev>
In-Reply-To: <277455.rc1440245032@nixpkgs.nixlore.dev>
References: <277455@nixpkgs.nixlore.dev> <277455.rc1440245032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277455#discussion_r1440317720
X-GitHub-Login: Vonfry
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

You are right. The header contents should be logged instead. I pushed a commit for it.
