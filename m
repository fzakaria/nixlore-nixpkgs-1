From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ci: update pinned nixpkgs & treefmt-nix and manage via npins
Date: Sat, 31 May 2025 20:26:55 +0000
Message-ID: <412758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412758
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that we are relying on a basically unmaintained treefmt-nix pin in `default.nix`. Instead of adding another update script, I figured we could just use `npins` in `--lock-file` mode, which just gives us a json lock file. We don't need any of npins' nix code, we can just consume that json file in the same way as before. But updating both pins is considerably easier. I still kept the wrapper script around it, so nobody needs to look up how to call it.

Also realized that we still have old nixpkgs-vet pin stuff, I forgot to remove that when moving to the nixpkgs-provided package.

## Things done

- [x] Tested update script to update pin.
- [x] Tested all `ci/` with new pin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412758
base-commit: a9e89393355c9f2f6b674c09dbec91bfc9d94977
