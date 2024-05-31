From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 31 May 2024 14:12:12 +0000
Message-ID: <315909.rc1622486546@nixpkgs.nixlore.dev>
In-Reply-To: <315909.rc1621963550@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.rc1621963550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1622486546
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
> @@ -6,7 +6,7 @@
>  4. Update the relevant argument defaults in `compose-android-packages.nix`
>  
>  # How to run tests
> -You may need to make yourself familiar with [tests](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests), and [Writing larger package tests](https://nixos.org/manual/nixpkgs/stable/#ssec-package-tests-writing) in the Manual, then run tests locally with:
> +You may need to make yourself familiar with [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests), and [Writing larger package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#writing-larger-package-tests), then run tests locally with:

Thanks for poking at this. Forgot to leave a comment on it.

Roughly intending these two link changes as a query to @infinisil about what internal READMEs should be doing here. 

- The first link could technically keep pointing to the manual, but the existing links from the repo to the stable manual basically mean that I can't update the underlying anchors that the README links use without breaking them until the stable manual catches up. 

    (Maybe it's fine to change it to use the unstable manual. Maybe it's fine to just let the legacy anchor catch these, but it did feel like I should go ahead and update them. In the specific context of _this_ README, it felt like sending them to the internal contributor docs in both cases is probably a small improvement.)
- I agree the links can be fragile, but the `ssec-package-tests-writing` section was roughly hollowed out and replaced with equivalent links into the master branch of the repo in the course of #245243, and this is just removing a click from the reader's path to reach the information they need:

    https://github.com/NixOS/nixpkgs/pull/245243/files#diff-99f4eb67c3def9d78bbb9ec86a7dced190f46ee7151c77dcbb15a6a08727a330L565-R39
    
    Edit: I guess that link can't auto-unfold the file with the linked lines. If you load the diff under `doc/contributing/coding-conventions.chapter.md`, the highlight should still be visible down at line 565.
- I guess I could technically make these relative file links so that it'd be easier to notice that they're broken during work on some other branch. (I'm skeptical it would often get noticed unless we have tooling to check for it.)

    ```suggestion
    You may need to make yourself familiar with [package tests](../../../README.md#package-tests), and [Writing larger package tests](../../../README.md#writing-larger-package-tests), then run tests locally with:
    ```
    
    I'll save actually applying that fix until infinisil weighs in, though.
