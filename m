From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 17:53:05 +0000
Message-ID: <308377.c2094326315@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094326315
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the classic mistake of expecting the `@attrs` pattern to respect the `?` pattern.

Example:
```nix
# a.nix
{ a ? "foo" }@attrs:
attrs.a or "bar"
```
When doing `import ./a.nix {}` this will evaluate to `"bar"` even though we told it that if `a` is unset set it to `foo`.
This is because `attrs` is actually just `{}`, exactly what we passed in.
