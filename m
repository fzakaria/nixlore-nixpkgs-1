From: "GideonWolfe" <GideonWolfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdhcoapp: manual bootstrap required for browser integrations
Date: Thu, 20 Feb 2025 21:04:51 +0000
Message-ID: <383755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383755
X-GitHub-Login: GideonWolfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When using the [Video DownloadHelper](https://addons.mozilla.org/en-US/firefox/addon/video-downloadhelper/) browser extension and the companion app `vdhcoapp`, Firefox does not recognize that the service/app is available until the user manually runs `vdhcoapp install`

### Steps to reproduce

1. Install [Video DownloadHelper](https://addons.mozilla.org/en-US/firefox/addon/video-downloadhelper/) on Firefox (I installed through the `ExtensionSettings` policy for `programs.firefox.policies` in the Firefox Home-Manager module)
2. Install `vdhcoapp` nix package
3. Attempt to open the extension UI, notice error about not finding companion app
4. run `vdhcoapp install` as suggested by the output of `vdhcoapp`
5. repeat step 3, notice error is gone and plugin works as expected 

I tried to test in Chromium, but the extension did not see any video playing on a Youtube page, which hasn't happened in FireFox, so no ideas there.

### Expected behaviour

Once installed, the package functions as expected with no manual intervention required from the user. For reference, I tested this app on Arch linux and the AUR packge `vdhcoapp-bin` did not require this step to use.

### Screenshots

n/a

### Relevant log output

```console
n/a
```

### Additional context

n/a

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/sbnwhhx7zjp45n53bkmnj4whg79aw8pq-source`

### Notify maintainers

@HannesGitH 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383755
