From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: music-assistant: missing sourceProvenance declarations
Date: Mon, 07 Apr 2025 15:37:21 +0000
Message-ID: <396843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396843
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

No nix build binaries are used for Spotify and Airplay providers.

### Steps to reproduce

```
services.music-assistant = {
    enable = true;
    providers = [
      "opensubsonic"
      "snapcast"
      "radiobrowser"
      "airplay"
      "spotify"
      "hass"
    ];
  };
```
1. Setup spotify / airplay. 
2. Watch your machine run binary native code fetched from the Internet.

### Expected behaviour

Fail to evaluate due to a binaryNativeCode declaration.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Should be set to `binaryNativeCode`as the upstream git repo contains at least 2 binaries for `{linux-aarch64, linux-x86_64, macos-arm64}`. 

- `librespot` static binary works and is used when the spotify provider is used
	- (available as standalone binary in nixpkgs).
		- but ma uses a fork 
			- https://github.com/music-assistant/librespot
- `cliraop`
	- 24.11: dynamically linked binary
	- unstable: static binary
	- not available in nixpkgs
		- https://github.com/music-assistant/libraop
		- https://github.com/philippe44/libraop/issues/36

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250319.b75693f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xnws56qm6sg7yc7dbw62c1y24s9jhcpf-source`

```

### Notify maintainers

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396843
