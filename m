From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incomplete Documentation: dockerTools
Date: Thu, 16 Jan 2025 12:23:03 +0000
Message-ID: <374290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374290
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

_edit: I found out that the documentation already [exists](https://ryantm.github.io/nixpkgs/builders/images/dockertools/#ssec-pkgs-dockerTools-helpers) but is a bit unclear - it only refers to the `buildImage` section but doesn't mention how to use those in `(build|stream)LayeredImage`. I didn't notice this part before because I wasn't looking at the `buildImage` documentation and I didn't get any hits on that section in my searches._

There are a few rather common caveats when using `pkgs.dockerTools` to build nix-based images for general use cases (like CI/CD).

It took me a few days and digging deep into the code and examples to find out how to fix these problems.

Specifically in my case:

- missing `/usr/bin/env` (as describled in #373143)
- missing ca certs (tools using openssl yield a rather cryptic error `TLS connect error: error:80000002:system library::No such file or directory`)

I think `dockerTools.usrBinEnv` and `dockertools.caCertificates` should be mentioned explicitly in the `dockerTools` documentation. I've seen many workarounds implemented by various people when I searched for a solution (mostly various `extraCommands`) but I never once stumbled upon a documentation that would clearly say "Add these to `content` and be done with it".

Perhaps even a section to address "common caveats with nix-based containers", I'm sure there are more common problems which already have an out-of-the-box solution but are hard to figure it out.

I only _deduced_ the existence and usage of `usrBinEnv` by looking at the code while I was looking for a solution to the cacert issue, which took me to [examples](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/examples.nix) where I found, hidden very [deep](https://github.com/NixOS/nixpkgs/blob/b0ee7f85f1ef68034f507db1974a3207837fc03f/pkgs/build-support/docker/examples.nix#L852), that it exists and how to use it.

iirc there was also a discussion about linking cacerts to `/etc/` in the containers by default


### Proposed solution

```markdown
(link this section from `buildImage`, `buildLayeredImage` and `streamLayeredImage` maybe?)

# Common caveats
Image-building functions do not provide some features commonly present in Linux distributions (including NixOS) and containers based on those distributions, for example CA certificates or `/usr/bin/env`.

Many of these features are already provided by `dockerTools`, but must be used explicitly.

## Add `/usr/bin/env`
NixOS-friendly bash scripts with `#!/usr/bin/env bash` don't work in images built with `dockerTools` by default.

To include `/usr/bin/env` add `dockerTools.usrBinEnv` to the image's `contents`:
\```nix
container = pkgs.dockerTools.buildLayeredImage {
  name = "my_container"
  contents = with pkgs; [
    ...
    dockerTools.usrBinEnv
    ...
  ];
}
\```
## Add CA certificates to predictable paths
There is no `/etc/pki/tls` and by extension no "system-wide" CA cert bundle in images built with `dockerTools` by default.

Common symptom is programs using OpenSSL (like `git` or `curl`) failing with errors like
\```sh
TLS connect error: error:80000002:system library::No such file or directory
\```

To expose CA cert bundle in well-known paths add `dockerTools.caCertificates` to the image's `contents`
\```nix
container = pkgs.dockerTools.buildLayeredImage {
  name = "my_container"
  contents = with pkgs; [
    ...
    dockerTools.caCertificates
    ...
  ];
}
\```
```

### Notify maintainers

I think maybe @Mic92 ?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374290
