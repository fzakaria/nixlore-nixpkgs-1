From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 24.11 release note should mention that services.ddclient.usev4 uses a different syntax than services.ddclient.use
Date: Wed, 12 Feb 2025 15:26:33 +0000
Message-ID: <381485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381485
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

NixOS 24.11's release note contains the following line:

> - `services.ddclient.use` has been deprecated: ddclient now supports separate IPv4 and IPv6 configuration. Use `services.ddclient.usev4` and `services.ddclient.usev6` instead.

However, it does not mention that the format of `usev4` is slightly different from `use`, which means one cannot simply change `use` to (e.g.) `usev4`. For example, `web` strategy has to be changed to `webv4` with all its parameters also renamed.

Coupled with the fact that ddclient module doesn't validate the config, it can causes someone (like me 😅) to simply change `use` to `usev4`, then forget to check that it ddclient still functions.

Thus, the release note should mention this difference, and remind the user that the config will have to be revised.

On a related note, I can't really find a documentation on what strategies are actually available for `usev4` and `usev6`. If you can also link it in the release note it would be nice.

### Proposed solution

```markdown

```

### Notify maintainers

@bjornfor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381485
