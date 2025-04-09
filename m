From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium/ungoogled-chromium: audio broken on 135.0.7049.52
Date: Wed, 09 Apr 2025 02:16:42 +0000
Message-ID: <397261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397261
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Chromium 135.0.7049.52 from nixpkgs (both `chromium` and `ungoogled-chromium`) does not play audio.
Tried on youtube as well as some other random websites.
Tried disabling all extensions.
Even tried a fresh profile with `chromium --user-data-dir=$(mktemp -d)`.

Sound _is_ allowed for all websites in the chromium settings, and I see a speaker icon on the tab (indicating the browser believes it's playing sounds). `pavucontrol` doesn't show any audio bar movement, though, for chromium (it does show it for other apps). And yes, chromium is unmuted and pointing at the correct sink in `pavucontrol`.

Other chromium-_based_ apps (electron, brave, chrome - all from nixpkgs) all work fine, though they may not have version parity per se, i.e. the issue may not be directly comparable.

For context - I use pipewire on swayfx, with pipewire's pulse emulation enabled.

I did _not_ try downgrading chromium, I'm not quite prepared for a full browser build atm, but I can try that if there's no other resort.

### Steps to reproduce

Go to https://www.youtube.com/watch?v=mTy6NeA2pQo - audio works fine in all browsers except chromium.

### Expected behaviour

audio works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Linux: 6.14.0 (stock kernel)
Pipewire: 1.4.1
nixpkgs revision: 063dece00c5a77e4a0ea24e5e5a5bd75232806f8

### Notify maintainers

@networkException @emilylange

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397261
