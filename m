From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: star: not available on aarch64 or darwin
Date: Thu, 26 Jun 2025 13:56:34 +0000
Message-ID: <420249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420249
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[star](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/star/package.nix) is currently not available on aarch64 or darwin

https://github.com/NixOS/nixpkgs/blob/b0f3749e2d26801ffdf6fbd8690841ce2240252f/pkgs/by-name/st/star/package.nix#L40-L46

aarch64-darwin in particular is a common end-user platform for this package and should be able to be built for it as discussed in association with the [recent version upgrade](https://github.com/NixOS/nixpkgs/pull/419937) https://nixpk.gs/pr-tracker.html?pr=419937

---

> Thanks. I suggest we merge [PR 419937](https://github.com/NixOS/nixpkgs/pull/419937) as it is, and then look into enabling x86_64-darwin, and then aarch64-linux & aarch64-darwin. aarch64 will require patching.
> 
> Ideally, we can get this done upstream. When I originally packaged STAR for NixOS, I first committed some changes upstream to remove hardcoded paths and improve maintainability.
> 
>  

 _Originally posted by @arcadio in [#419752](https://github.com/NixOS/nixpkgs/issues/419752#issuecomment-3008358419)_

> However, Conda appears to have builds for aarch64, so adding support might not be difficult.

 _Originally posted by @arcadio in [#419752](https://github.com/NixOS/nixpkgs/issues/419752#issuecomment-3005316082)_

---

I believe you're referencing 

- https://github.com/bioconda/bioconda-recipes/blob/25923c31f818834b48d971443f8ead41178a20a0/recipes/star/build.sh
which follows this path for aarch64/arm64
https://github.com/bioconda/bioconda-recipes/blob/25923c31f818834b48d971443f8ead41178a20a0/recipes/star/build.sh#L36-L38

and

- https://github.com/bioconda/bioconda-recipes/blob/25923c31f818834b48d971443f8ead41178a20a0/recipes/star/meta.yaml ,
which has two osx-specific modifications that may or may not be useful to reference for the nix derivation

```yaml
source:
  url: https://github.com/alexdobin/STAR/archive/{{ version }}.tar.gz
  sha256: {{ sha256 }}
  patches:
    # Fixing shared lib issues
...
    - patches/0004-use-cxxflags-depends.patch   # [osx]
...
  host:
...
    - llvm-openmp   # [osx]
```

The referenced patch file is in https://github.com/bioconda/bioconda-recipes/blob/25923c31f818834b48d971443f8ead41178a20a0/recipes/star/patches/0004-use-cxxflags-depends.patch .

_Originally posted by @cameronraysmith in https://github.com/NixOS/nixpkgs/issues/419937#issuecomment-3006278774_

---

> aarch64 will require patching. Ideally, we can get this done upstream. When I originally packaged STAR for NixOS, I first committed some changes upstream to remove hardcoded paths and improve maintainability.

- [x] enable x86_64-darwin #420855
- [x] enable aarch64-linux & aarch64-darwin #420855

> _Originally posted by [@arcadio](https://github.com/arcadio) in [#419752](https://github.com/NixOS/nixpkgs/issues/419752#issuecomment-3008358419)_

---

Related

- #421968
  - [repology](https://repology.org/project/rna-star/versions) https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2181428073

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420249
