From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: `buildComposerProject2` does not work with Drupal projects
Date: Tue, 14 Jan 2025 04:29:49 +0000
Message-ID: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Composer puts Drupal project dependencies into directories under `/web`, and not `/vendor` as `buildComposerProject2` seems to expect. So, building a Drupal project completes, but most of the files are missing.

### Steps to reproduce

I'm listing roughly the commands I ran to reproduce this bug:
```bash
nix run nixpkgs#phpPackages.composer create-project drupal/recommended-project foo
cd foo
# Grab a recommended .gitignore
wget https://git.drupalcode.org/issue/drupal-3082958/-/blob/3082958-add-gitignores-to/composer/Template/RecommendedProject/.gitignore
# Require a module dependency
nix run nixpkgs#phpPackages.composer require drupal/admin_menu
ls web/modules/contrib
# ^ will print 'admin_toolbar'
nix flake init
git init
git add .
```

Change the flake outputs to look something like this:

```flake.nix
    packages.x86_64-linux.default = self.packages.x86_64-linux.composer;

    packages.x86_64-linux.composer = nixpkgs.legacyPackages.x86_64-linux.php.buildComposerProject2 (finalAttrs: {
      pname = "foo";
      version = "1.0.0";
      src = ./.;
      # Please fix the hash in the usual way :)
      vendorHash = "";
      # Whether these are false or true seems to make no difference.
      composerNoPlugins = false;
      composerNoScripts = false;
    });
```

Then run:

```bash
nix build
ls result/share/php/foo/
```

### Expected behaviour

`ls result/share/php/foo/` should include Drupal's file structure under `/web`

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-50-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373626
