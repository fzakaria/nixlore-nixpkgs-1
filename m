From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 02:28:09 +0000
Message-ID: <351056.rc1978507891@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.c11ed93724c7@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.c11ed93724c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978507891
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json b/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json
> @@ -0,0 +1,32 @@
> +{
> +    "elpa": {
> +        "overlay_url": "https://raw.githubusercontent.com/nix-community/emacs-overlay/master/repos/elpa/elpa-generated.nix",

Could you make it configurable so that we can use a specific commit hash.  This is useful when someones create an elisp bump PR and you want to verify that they does not change anything from `emacs-overlay`.

I used to do it by manually change **one** url of the `update-from-overlay` script.  Now I have to change **multiple** urls.
