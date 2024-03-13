From: "ships" <ships@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Correct way to build useful and interactive OCI images
Date: Wed, 13 Mar 2024 19:01:56 +0000
Message-ID: <295681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295681
X-GitHub-Login: ships
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Hi friends, I am packaging software to deploy in a minimal container into cloud environments with nix. The packaging and building of the software itself is going well, however from time to time it is desirable for the user to start with a `bash` entrypoint and call the tools from there interactively, rather than relying on the predefined `Cmd`.

When I try to set that up like so:
```
        ociImg = pkgs.dockerTools.buildImage {
          name = "inferenceql.gpm.sppl";
          copyToRoot = [ myPkg pkgs.bashInteractive ]  ;
        };
```
The `bash` is available however it's mostly broken, missing essential tools like `which`, `ls`, and so on. The `$PATH` in the container is set to generic `/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin` but nothing is there which I didn't explicitly specify. No surprise, that is nix!

However I expect the desired outcome (a container that is minimal but has all the basics you would expect of a Bash shell) is quite common, and though I am willing to enumerate every shell tool it seems unergonomic and like someone has got an idiomatic solution.

So, what is the idiomatic solution? I would prefer not to build `from` an OS base image, but am ultimately willing to do so; i would prefer not to enumerate the commands, but am willing to do so.

## Proposal

An example in the `dockerTools.buildImage` repository, and possibly documentation elsewhere as to what we recommend to the community.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295681
