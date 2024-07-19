From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 01:18:51 +0000
Message-ID: <328074.rc1683650783@nixpkgs.nixlore.dev>
In-Reply-To: <328074.rc1682047311@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev> <328074.rc1682047311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1683650783
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -7,6 +7,8 @@ in
>  {
>    inherit (pkgs) emacspeak;
>  
> +  emacswiki = callPackage ./manual-packages/emacswiki { };

Technically the source is the Emacswiki git repo.
Also, the Emacswiki can be kept frozen - their snippets are not being updated since decades.

------------------------------------

To be honest I believe those packages should not be distributed by Nixpkgs.

They were removed from MELPA a long time ago because they were reputed insecure by design (anyone can edit a wiki). Some were migrated, others were effectively abandoned.

Essentially they are candidates for removal, per https://github.com/NixOS/rfcs/pull/180

  Many links documenting MELPA deleting Emacswiki
https://github.com/melpa/melpa/issues/5034
https://github.com/melpa/melpa/pull/5008

https://www.reddit.com/r/emacs/comments/7vocqa/comment/dtuhzmt/
https://www.reddit.com/r/emacs/comments/f4may5/why_melpa_has_decided_to_no_longer_accept_lisp/
https://www.reddit.com/r/emacs/comments/7suq6d/melpa_has_stopped_distributing_insecure_emacswiki/
https://www.reddit.com/r/emacs/comments/7vocqa/update_on_melpa_removing_emacswiki_packages_they/
https://www.reddit.com/r/emacs/comments/72b2ms/discussion_about_removing_all_emacswiki_packages/
