From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-melpa: try to fix some compatiblility issues on cl-lib and url-retrive.
Date: Wed, 03 Jan 2024 10:56:39 +0000
Message-ID: <277455.rc1440320268@nixpkgs.nixlore.dev>
In-Reply-To: <277455.rc1440242257@nixpkgs.nixlore.dev>
References: <277455@nixpkgs.nixlore.dev> <277455.rc1440242257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277455#discussion_r1440320268
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el b/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
> @@ -257,10 +257,8 @@ return Promise to resolve in that process."
> [...]
>              (funcall resolve (condition-case err
>                                   (progn
> -                                   (goto-char (point-min))
> -                                   (search-forward "\n\n")
> -                                   (message (buffer-substring (point-min) (point)))
> -                                   (delete-region (point-min) (point))
> +                                   (message "%S" (url-http-parse-headers))
> +                                   (goto-char url-http-end-of-headers)

It is wired. `(search-forword "\n\n")` failed on the day I tested, but it works today. It is not an issue caused by emacs 29, but something on ~~melpa server or~~ my local network probably.
IMO, url-http maintained by emacs itself is better than a manual parser here. I edited the pr title and commit message.
