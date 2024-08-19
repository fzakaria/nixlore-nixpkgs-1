From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.fastapi: cannot use inside python env because of executable name clash with fastapi-cli
Date: Mon, 19 Aug 2024 15:27:35 +0000
Message-ID: <335841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335841
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not too long ago `fastapi` was updated to have `fastapi-cli` as its dependency. However both python packages have a `$out/bin/fastapi`, so the `env` created from `python3.withPackages` can't successfully build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build `(python3.withPackages (ps: [ ps.fastapi ])).env`
2. Get error:
```
error: collision between `/nix/store/jjlprf16a0skl1pmqxkgbzg96f59mr38-python3.12-fastapi-cli-0.0.4/bin/fastapi' and `/nix/store/zm8in64c2gzbnfc6cajc2v5v14l5q8fv-python3.12-fastapi-0.112.0/bin/fastapi'
```
### Expected behavior
Not exactly sure what should be done, since I'm not familiar with the `fastapi` cli tools.

### Additional context
As a workaround you can probably do
```
fastapi.overrideAttrs {
  postInstall = ''
    rm -r $out/bin
  '';
}
```
### Notify maintainers

@wd15 (listed in meta.maintainers)
@mweinelt (author of the [version bump commit](https://github.com/NixOS/nixpkgs/commit/154042fc2c19f0848ffcef036f9c6c4dcca349a6) that added the dependency)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335841
