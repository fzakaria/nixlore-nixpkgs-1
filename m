From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Tue, 16 Jul 2024 03:02:03 +0000
Message-ID: <311459.c2229910571@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2229910571
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki said:

> Maybe we should not add the docs with `pkgs-by-name`, but via an overlay or add an exclude from checks since it will always import files from `doc/`?

This is the direction I went. The current `nixpkgs-check-by-name` failure [says this](https://github.com/NixOS/nixpkgs/commit/4f7ce0474c46fbba2de0382d43a68d5c01aae4a7/checks/27487167585/logs):

```
- Attribute `pkgs.nixpkgs-manual` is a new top-level package using `pkgs.callPackage ./pkgs/data/documentation/nixpkgs-manual { /* ... */ }`.
  Please define it in pkgs/by-name/ni/nixpkgs-manual/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.

This PR introduces additional instances of discouraged patterns as listed above.
Merging is discouraged but would not break the base branch.
```

This is now ready for review, I think.
