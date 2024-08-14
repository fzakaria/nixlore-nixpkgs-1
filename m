From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 14 Aug 2024 12:35:30 +0000
Message-ID: <330589.rc1716846179@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1714824677@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1714824677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1716846179
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -97,4 +97,4 @@ stdenv.mkDerivation (finalAttrs: ({
>    '' + postInstall;

Note that there are [two kinds][0] of postInstall hooks, one is defined in nix files with the attr `postInstall`, others are defined as an array called `postInstallHooks` in [setup hooks][1].  For the first kind of hook, it is indeed destroyed/substituted.  For the second kind of hook, generally it is queued using `preInstallHooks+=(...)`.  Here, we only talk about the first kind of hook.

[0]: https://github.com/NixOS/nixpkgs/blob/c3aa7b8938b17aebd2deecf7be0636000d62a2b9/pkgs/stdenv/generic/setup.sh#L173
[1]: https://nixos.org/guides/nix-pills/20-basic-dependencies-and-hooks#setup-hooks
