From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-melpa: try to fix some compatiblility issues on cl-lib and url-retrive.
Date: Wed, 03 Jan 2024 09:36:25 +0000
Message-ID: <277455.rc1440242257@nixpkgs.nixlore.dev>
In-Reply-To: <277455.patch.2e2097cb9668@nixpkgs.nixlore.dev>
References: <277455@nixpkgs.nixlore.dev> <277455.patch.2e2097cb9668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277455#discussion_r1440242257
X-GitHub-Login: jian-lin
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

> fix an compatiblility issue with emacs 29 and recent melpa update

Could you explain what the issue is and why this change fixes that issue?
