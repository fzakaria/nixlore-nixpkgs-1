From: "callyral" <callyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita: No LADSPA plugins were found!
Date: Tue, 23 Apr 2024 23:04:14 +0000
Message-ID: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410
X-GitHub-Login: callyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Krita crashes when selecting an audio file for an animation. It's something to do with LADSPA plugins and MLT.

Relevant part of the error output (running Krita with terminal, mp3 file):
```
No LADSPA plugins were found!

Check your LADSPA_PATH environment variable.
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_REPOSITORY")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 363
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_PROFILES_PATH")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 364
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_PRESETS_PATH")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 365
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Krita
2. Run `krita` using the terminal (so you can see the console output)
3. Create a new image (Control+N)
4. Choose the animation workspace after image creation
5. Choose an audio file (I tested **MP3, OPUS and WAV** too)
6. After the 5th step, Krita will freeze for a second and crash.

### Expected behavior
To be able to use audio in Krita by installing a `krita-ladspa` package, or having it come with the `krita` package.

### Additional context
I don't think this issue's a Krita bug, as I'm fairly sure this doesn't happen on other Linux distributions.

### Notify maintainers

Mantainers of the `krita` package:
@abbradar
@sifmelcara
@nek0

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.20240416.66adc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/6bf943g0mlhymyffs9dflzgc78r93s60-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306410
