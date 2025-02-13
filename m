From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Thu, 13 Feb 2025 23:01:24 +0000
Message-ID: <369215.c2657886915@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-2657886915
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the use of some `builtins` should be discouraged (as listed above), but we should carefully choose where to enforce those rules.

IMO there are three sides of `nixpkgs.lib`:

- within nixpkgs:
  - (1) what `lib` maintainers are allowed to use, i.e. usages within the `lib/` directory
  - (2) what maintainers can use inside the nixpkgs repo but external to `lib/` directory (like in `maintainers/`, `nixos/`, `pkgs/`, etc.)
- externally (when using nixpkgs as a dependency)
  - (3) exported functions users can call

For (1), I personally don't see any issue with using impure functions and we already have quite a few of them in there

For (2), I favor we export all **allowed** `builtins` along with the standard `nixpkgs.lib` implementation. Module/package maintainers should only use exported functions (and their own custom functions, but we strictly disallow the use of `builtins`).

For (3), no restriction, export full `builtins` + `nixpkgs.lib`, and standard `nixpkgs.lib` implementation take precedence when there's a name collision)
