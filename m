From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanidm: Don't request CAP_NET_BIND_SERVICE unconditonally
Date: Wed, 04 Jun 2025 00:27:37 +0000
Message-ID: <413756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/4c727c8162f59a4bcd407cc33a9f76b7d049593e/nixos/modules/services/security/kanidm.nix#L907-L912

Only if the settings configure a privileged port should the service be given the capability to allocate it.

### Steps to reproduce

Enable `services.kanidm.enableServer`. Don't bind to a privileged port. Obvserve the `kanidm.service` unit having the capability.

### Expected behaviour

Check the `serverSettings.bindaddress` and `serverSettings.ldapbindaddress` for privileged usage

### Screenshots

n/a

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

### Notify maintainers

@adamcstephens @Flakebi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413756
