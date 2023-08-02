From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using and documenting the module system outside NixOS
Date: Wed, 02 Aug 2023 16:02:47 +0000
Message-ID: <338959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338959
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS, home-manager, nix-darwin (and some others) use the NixOS module system. As it can be used outside NixOS, I'll refer to it as the module system.

### Instatiating `eval-modules` 

Creating your own module system evaluation begins as a simple task. All you need is `lib.evalModules` and supply it your module list. I believe this is not documented anywhere, but it is easy enough to put together.

### Documenting your own module system

I believe a step forward towards having better documentation for the nix ecosystem is providing the users with tools for documenting their work. Unfortunately this is not the case for `eval-modules`. The tools to document the module system, are not documented anywhere! (or at least I didn't find any doc)

By digging the source code, NixOS uses `pkgs.nixosOptionsDoc` which can be used to generate markdown or asciidoc, or other intermediate representation formats like JSON. It would be nicer to have some pre-made solution to output some static webpage ready to publish on GitHub pages or similar.

And to this day, I don't know how I can generate man-pages out of a module system implementation.

### Example

Last month I created [wrapper-manager](https://github.com/viperML/wrapper-manager), which uses the module system. I had to go through reading source code of the nixos and HM manuals to put together a solution. Even after that, I am left with some raw markdown that I have to [wire up into hugo](https://github.com/viperML/wrapper-manager/tree/master/doc), with this result: https://viperml.github.io/wrapper-manager/docs/module


### Proposal

- Document how to use `eval-modules` for a custom module implementation.
- Provide tools for easily documenting a `eval-modules` result

Add :+1: to [issues you find important](https://github.com/NixOS/nix.dev/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338959
