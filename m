From: "thkoch2001" <thkoch2001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: rustic-server 0.4.4
Date: Sat, 07 Jun 2025 16:10:19 +0000
Message-ID: <414785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414785
X-GitHub-Login: thkoch2001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

rustic-server

### Upstream version

0.4.4

### Nixpkgs version

-

### Changelog

_No response_

### Additional context

I've created a package.nix for myself and thought I'd share it. I'm new to nix and don't know a better way yet.
Upstream does not declare the package ready for production use yet, so it might not yet be fit for inclusion in nixpkgs?

```
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  nix-update-script,
}:

rustPlatform.buildRustPackage rec {
  pname = "rustic-server";
  version = "0.4.4";

  src = fetchFromGitHub {
    owner = "rustic-rs";
    repo = "rustic_server";
    tag = "v${version}";
    hash = "sha256-iRzonXfMyLnB7uDZsoQO+DgKettb/34SWQ21Zpb1cpA=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-otphM/D6O1HNhJwkETFtAGzDqwWOXhH7NDh0hPTQN9U=";

  passthru.updateScript = nix-update-script { };

  meta = {
    homepage = "https://github.com/rustic-rs/rustic_server";
    changelog = "https://github.com/rustic-rs/rustic_server/blob/${src.rev}/CHANGELOG.md";
    description = "A REST server built in rust for use with rustic/restic";
    mainProgram = "rustic-server";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    license = [
      lib.licenses.agpl3Plus
    ];
    maintainers = [
      lib.maintainers.nobbz
      lib.maintainers.pmw
    ];
  };
```

### Notify maintainers

Tagging rustic maintainers in case they'd also like to maintain rustic-server
@NobbZ @philipmw


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414785
