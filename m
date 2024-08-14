From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 14 Aug 2024 12:10:10 +0000
Message-ID: <330589.rc1716812634@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1714824677@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1714824677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1716812634
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -97,4 +97,4 @@ stdenv.mkDerivation (finalAttrs: ({
>    '' + postInstall;

Well, well, well...

Searching some packages, I have found that e.g. `copyDesktopItems` injects itself at postInstallHooks.
```nix
postInstallHooks+=(copyDesktopItems)
# rest of code
```
It implies that post installation hooks are "queued" but not destroyed/substituted.
(And it explains why we need to never forget the `runHook pre<phase-name>`...)

That being said, curiously the consistency is not in substituting pre/post phases, but in queueing them.
So I vote for `+` instead of `or`.
