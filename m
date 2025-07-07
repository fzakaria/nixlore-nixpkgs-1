From: "plzfgme" <plzfgme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eudic: cannot play the pronunciation audio of words
Date: Mon, 07 Jul 2025 16:39:20 +0000
Message-ID: <423253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423253
X-GitHub-Login: plzfgme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

eudic cannot play the pronunciation audio of words, because it cannot locate the bundled GStreamer plugins.

I fixed this by overriding the derivation with the following:

```nix
      (eudic.overrideAttrs
        (oldAttrs: {
          installPhase = ''
            runHook preInstall

            mkdir -p $out
            cp -r usr/* $out/

            makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
              --inherit-argv0 \
              --set GST_PLUGIN_PATH $out/share/eusoft-eudic/gstreamer-1.0 \
              --set GST_PLUGIN_SYSTEM_PATH $out/share/eusoft-eudic/gstreamer-1.0

            runHook postInstall
          '';
        }))
```

### Steps to reproduce

- install and run eudic
- go to any word and click the button to play the audio

### Expected behaviour

The audio is played

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`

### Notify maintainers

@jackyliu16 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423253
