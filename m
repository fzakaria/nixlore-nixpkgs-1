From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab-runner: gitlab-runner service reloads, not restarts, even if the gitlab-runner itself changes
Date: Fri, 14 Mar 2025 14:16:12 +0000
Message-ID: <389838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389838
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

decb3dc0721ce0636ef23275e03b88a9e03758ca

### Describe the bug

Changing services.gitlab-runner.package doesn't cause a restart of the service even though now a completely new binary should be running.

### Steps to reproduce

services.gitlab-runner.enable and run it;

I guess one can then set `services.gitlab-runner.package = pkgs.hello` and I think it'll just keep working as if nothing happened? It'll reload the config file with old binary, I think. Doing systemctl restart manually on the machine makes it use the fresh binary.

Anyway, something is fishy.


I'm patching gitlab-runner to add some logging etc which is how I noticed: after changing the gitlab-runner, it would still keep running the old version and I had to manually restart it after `switch`.

### Expected behaviour

Config changes should cause reloads but package changes should cause restarts.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I'm using NixOS with

```nix
builtins.fetchTarball {
      name = "nixpkgs";
      url = "https://github.com/NixOS/nixpkgs/archive/decb3dc0721ce0636ef23275e03b88a9e03758ca.tar.gz";
      sha256 = "sha256:17cvqi1ac8cplwfxxa7c45j2sncph2wq7h3wiv3vgwvlrhr8b22n";
    }
```


### Notify maintainers

@NixOS/gitlab 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389838
