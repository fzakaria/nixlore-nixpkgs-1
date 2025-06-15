From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: caddy webserver uses http for virtual hosts
Date: Sun, 15 Jun 2025 15:16:57 +0000
Message-ID: <416993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416993
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

(May not be a bug, could be intentional. I just don't think there's any other label that fits)
The config for using caddy as the webserver maps the drupal sites to http only virtualhosts.

I would expect when using caddy that my virtualhosts use the builtin https redir and cert fetching.

### Steps to reproduce

Set `services.drupal.webserver` to `caddy`

### Expected behaviour

When using caddy it is expected that all virtualhosts protocols are usually unspecified (leading to caddy's default https redir behavior), or https

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This may be an intentional choice, but seems weird in the case of caddy.
If this is intentional it should be specified in the service option description for `webserver`.

And, of course, if I've overlooked some reasoning that's painfully obvious, excuse my slow brain!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/59ls65ppq5jhlxjgg180sjv2darsnhpc-nixos/nixos`

### Notify maintainers

@OulipianSummer 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416993
