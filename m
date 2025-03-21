From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 15:28:46 +0000
Message-ID: <391791.c2743724200@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791#issuecomment-2743724200
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may still work, but I still do not understand how.

Yes, it works.  `mu` is added to `exec-path` by [`withPackages`](https://github.com/NixOS/nixpkgs/blob/5f5d8946f66dd9c6615ffd7cc00e6185acc1a1dc/pkgs/applications/editors/emacs/build-support/wrapper.nix#L172).

> Why do we not switch to propagatedUserEnvPkgs for the other ones?

As I said above, these methods have pros and cons.  I do not think there is a best one.

> Are the downsides documented somewhere?

No.  Here is what I have in my notes:

```org
- problem
  - not work of out the box if only the elisp package is installed without the needed runtime dependencies
  - missing runtime dependencies may cause build failure
- existing methods
  - patch to use store patch, usually done by ~substituteInPlace~
    - pros
      - the nix way
    - cons
      - package maintainer has to make a choice for users if there are multiple choices, e.g., =pkgs.git= vs =pkgs.gitMinimal=
      - users may have their own choice, e.g., =pkgs.myGit= packaged by users themselves or =pkgs.git.override { ... }=
        - not an issue if users use overlay to change maintainers' choice, but that is not always desirable
      - increases closure size if users make a different choice than package maintainers
  - ~propagatedUserEnvPkgs~
    - pros
      - easier than patching for package maintainers, smaller maintenance burden
    - cons
      - the same as patching?
      - have issues
        - [[https://github.com/NixOS/nixpkgs/issues/43049][Deprecate propagatedUserEnvPkgs]]
        - [[https://github.com/NixOS/nix/issues/1747]['nix-shell -p' should take nix-support/propagated-user-env-packages into account]]
        - [[https://github.com/NixOS/nixpkgs/issues/347093][doc request]]
        - [[https://github.com/NixOS/nixpkgs/issues/73967][Document how gtk themes and propagatedUserEnvPkgs work]]
  - ~buildWithGit~: only add runtime dependencies at build time to make build not fail
    - pros
      - not cause build failure
    - cons
      - not work out-of-the-box at runtime: users have to make the runtime dependencies available
  - do nothing (the majority of elisp packages)
    - pros
      - users can make their own choice
    - cons
      - not work out-of-the-box at runtime: users have to make the runtime dependencies available
      - may cause build failure
- ways for users to add runtime dependencies
  - global
    - ~environment.systemPackages=~
    - ~home.packages~ from home-manager
  - local to Emacs
    - ~emacs.pkgs.withPackages (_: [ pkgs.foo ])~
      - cons: only work for ~executable-find~
```
