From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Mon, 07 Jul 2025 19:53:09 +0000
Message-ID: <423304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves the labels job into a separate `ci/` subfolder to run it locally. This eases debugging *a lot*.

The idea is to create a local environment that mostly matches `actions/github-script` in the key components that we use.

Ultimately, I'd like to merge this more with the nix code about labels, but I don't have the path to that goal fully sketched out, yet.

This should be a good first step, because it actually.. works. I can run this locally to test. In dry mode, so that I don't accidentally set wrong labels. We might want to add a better interface on top - something where it's possible to pass PR numbers to test, maybe? This would make working with special cases much easier.

The main commit moving the big chunk from the workflow file to the javascript file is a 1:1 move - no changes except indentation and wrapping it inside the function. This should make it reviewable.

## Things done

- [x] Test whether the workflow still works.
- [x] Tested locally.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423304
base-commit: f8e3d1afbb3c784541aa1eab10db8deffb937e16
