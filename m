From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: init at 23.1.0
Date: Wed, 16 Oct 2024 14:37:41 +0000
Message-ID: <349046.c2417035566@nixpkgs.nixlore.dev>
In-Reply-To: <349046@nixpkgs.nixlore.dev>
References: <349046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349046#issuecomment-2417035566
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
- Attribute `pkgs.nodejs-slim_23` is a new top-level package using `pkgs.callPackage ./pkgs/development/web/nodejs/v23.nix { /* ... */ }`.
  Please define it in pkgs/by-name/no/nodejs-slim_23/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.

- Attribute `pkgs.nodejs_23` is a new top-level package using `pkgs.callPackage ./pkgs/development/web/nodejs/v23.nix { /* ... */ }`.
  Please define it in pkgs/by-name/no/nodejs_23/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.

This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
```

That would be inconsistent with the other Node.js packages. @NixOS/nixpkgs-vet, please advise.
