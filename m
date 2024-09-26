From: "rrrodzilla" <rrrodzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autogluon: init at version 1.1.1
Date: Thu, 26 Sep 2024 03:44:57 +0000
Message-ID: <344559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344559
X-GitHub-Login: rrrodzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce the behavior:

Attempt to build the autogluon package from PR #340365.
The Ofborg CI build has been stuck for >18 days and is not completing the checks for this PR. This is preventing further progress and review. This seems reminiscent of Issue #170816

### Build log

autogluon, autogluon.passthru.tests on aarch64-darwin Queued — Waiting to run this check...
```
$ ofborg-viewer --version
ofborg-viewer, version 0.3.4 (532b6ada7baa277d1c49b35496af44027a69d5f8)
$ man ofborg-viewer

ofborg-viewer(web)            ofborg web interface           ofborg-viewer(web)

NAME
    ofborg-viewer — Build logs web interface

DESCRIPTION
    ofborg-viewer is a web interface that aggregates  the currently in-progress
    build logs made by ofborg.

    New logs for the given build will  be added to  the discovered logs  at the
    top of the interface. Clicking them or activating them through the keyboard
    shortcuts of your browser will show them.

    The  log will  autoscroll  when  the logger  interface  is scrolled  at the
    bottom. Scrolling up will stop the autoscroll until scrolled back down.

→ logger starting
→ fetching existing attempts for nixos/nixpkgs.340365
Socket created...
→ fetching log for 347f60af-c069-425d-906e-407d7161daca
→ fetching log for 9e4b474b-b8bb-4bb8-a005-08f8025b70e0
→ fetching log for 059e057e-9707-4aad-b991-9de753cd38a5
Connected...
Subscribing to "nixos/nixpkgs.340365"...
```

Additional context
The PR adds AutoGluon 1.1.1 to Nixpkgs, a machine learning toolkit that automates machine learning tasks. Tests are disabled because they are not used in the main full_install.sh file, and the package aims to replicate AutoGluon’s normal installation behavior. The PR originally reopened after inadvertent closure of #340011.

Link to PR: https://github.com/NixOS/nixpkgs/pull/340365

Notify maintainers
Please check and assist in resolving this issue. Relevant maintainer: Me - @rrrodzilla

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jvr4c9nb6xzw365px5gxh34sk88fqa7w-nix-info
copying path '/nix/store/jvr4c9nb6xzw365px5gxh34sk88fqa7w-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/rrrodzilla/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344559
