From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_psi-plus:_1.5.1653_=E2=86=92_1.5.2072?=
Date: Mon, 17 Mar 2025 16:39:30 +0000
Message-ID: <390708.rc1999191585@nixpkgs.nixlore.dev>
In-Reply-To: <390708.r2691301501@nixpkgs.nixlore.dev>
References: <390708@nixpkgs.nixlore.dev> <390708.r2691301501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390708#discussion_r1999191585
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -19,46 +19,38 @@
>    libgpg-error,
>    libsignal-protocol-c,
>    usrsctp,
> -

> QtKeychain (optional)
>
> — https://github.com/psi-plus/psi-plus-snapshots/blob/master/INSTALL.md

You would want a `withQt ? true` (or false? what is more common here?) & then later `lib.optionals withQt [ qtkeychain …rest_of_qt_libs ]`

Same applies for OMEMO. I know this would widen the scope of this ‘simple version bump’, but something better would come out of the other side if these optional dependencies were properly set to optional. As an anecdote, a week or 2 ago notmuch was broken, & had more tools used `withNotmuch` I could have easily `override`d a fix for my issue.

Do you think you could add a commit prior to the version upgrade to group some of this optional libraries properly?
