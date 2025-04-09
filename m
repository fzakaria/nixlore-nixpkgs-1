From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allegro5: includes entire apple-sdk in closure on *-darwin (`AllegroTargets.cmake`)
Date: Wed, 09 Apr 2025 20:23:38 +0000
Message-ID: <397472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397472
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`"${allegro5}/lib/cmake/AllegroTargets.cmake"` contains references to `apple-sdk`, causing the entire SDK (>1GiB) to be unnecessarily pulled into the closure of any package built against Allegro 5.

### Steps to reproduce

With flakes:
```console
$ nix path-info -Sh 'nixpkgs#allegro5'
/nix/store/rq6z7c0raf5pcway2xapl16f0zdq83wm-allegro-5.2.10.1	   1.1 GiB
$ nix path-info -Shr 'nixpkgs#allegro5' | grep apple-sdk
/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3                         	   1.1 GiB
$ grep -Er '/nix/store/[0-9a-z]+-apple-sdk' "$(nix build 'nixpkgs#allegro5' --no-link --print-out-paths)"
/nix/store/rq6z7c0raf5pcway2xapl16f0zdq83wm-allegro-5.2.10.1/lib/cmake/allegro/AllegroTargets.cmake:  INTERFACE_LINK_LIBRARIES "/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework;/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework;/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreVideo.framework;/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework;/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework"
/nix/store/rq6z7c0raf5pcway2xapl16f0zdq83wm-allegro-5.2.10.1/lib/cmake/allegro/AllegroTargets.cmake:  INTERFACE_LINK_LIBRARIES "Allegro::allegro;/nix/store/3ayfd0l7ps93h2fbd26nsk0crnr3n2jj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework;/nix/store/wiq4cdqzwjzz8mkpvxf5phczqq22q14g-openal-soft-1.23.1/lib/libopenal.dylib"
```
With channels:
```console
$ grep -Er '/nix/store/[0-9a-z]+-apple-sdk' "$(nix-build '<nixpkgs>' -A allegro5 --no-out-link)"
/nix/store/szn0bc7yhx2j3zaa2vlz7m341kjrkwnf-allegro-5.2.9.1/lib/cmake/allegro/AllegroTargets.cmake:  INTERFACE_LINK_LIBRARIES "/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework;/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework;/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreVideo.framework;/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework;/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework"
/nix/store/szn0bc7yhx2j3zaa2vlz7m341kjrkwnf-allegro-5.2.9.1/lib/cmake/allegro/AllegroTargets.cmake:  INTERFACE_LINK_LIBRARIES "Allegro::allegro;/nix/store/p3gdfrw7944sdywvngr2qn1kpqb2ampv-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework;/nix/store/hygp463haz57wzq2idr06a96nzjshhha-openal-soft-1.23.1/lib/libopenal.dylib"
```
### Expected behaviour

The Apple SDK should not be included as a runtime dependency.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The references are in `lib/cmake/AllegroTargets.cmake`, which should only be needed when _building_ against Allegro 5. Adding `outputs = ["out" "dev"];` seems to move that file aside along with the headers, and reduce the closure size of the main output to 70.1 MiB. I haven't yet confirmed whether that impacts builds for any other packages depending on `allegro5`, though.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.4.0, macOS 10.16` (actually macOS 15.4)
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixpkgs-24.11-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Also tested against `master`.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@7c6f434c

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397472
