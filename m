From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Clarify conditions for rust packages in nixpkgs
Date: Mon, 27 Jan 2025 21:41:40 +0000
Message-ID: <377257.c2616956385@nixpkgs.nixlore.dev>
In-Reply-To: <377257@nixpkgs.nixlore.dev>
References: <377257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377257#issuecomment-2616956385
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the same holds true for [importing a `Cargo.lock` file](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file).

Importing a `Cargo.lock` is not disallowed. What's disallowed is using a fetcher to get said lockfile, then importing it (since any nixpkgs fetcher is a derivation). So you could not, for example, write (assuming `src` is referring to the output of a fetcher)

```nix
  cargoLock.lockFile = "${src}/Cargo.lock";
```

as the content of `cargoLock.lockFile` is read into the nix evaluator.

Vendoring the lockfile and writing something like

```nix
  cargoLock.lockFile = ./Cargo.lock;
```

is still permissible, though it's the last resort if you can't find a better option (since said lockfiles are huge and do bloat the repo).

In any case, I don't think the nixpkgs manual is the correct place for such info, and it better live in dev-specific READMEs in the repo instead.
