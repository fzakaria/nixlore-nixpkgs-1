From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Tue, 13 Aug 2024 07:41:12 +0000
Message-ID: <330589.rc1714824677@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1714824677
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -97,4 +97,4 @@ stdenv.mkDerivation (finalAttrs: ({
>    '' + postInstall;

Almost all other attrs are overridden by user-defined values.  Applying that pattern to `postInstall` means changing `postInstall = '' .... '' + postInstall` to `postInstall = args.postInstall or '' ... ''`, which means if users define `postInstall`, their package never does native compilation.  I think this is very bad.  However, inconsistence is also not good.  WDYT?
