From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: collabora-online
Date: Mon, 31 Mar 2025 20:13:55 +0000
Message-ID: <394999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394999
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build `collabora-online`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/293592506/nixlog/1

### Relevant log output

```console
kit/ChildSession.cpp:2201:52: error: no matching function for call to 'lok::Document::renderNextSlideLayer(unsigned char*, bool*, char**)'
 2201 |     done = getLOKitDocument()->renderNextSlideLayer(pixmap.data(), &bIsBitmapLayer, &msg);
      |            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from kit/Kit.hpp:29,
                 from kit/ChildSession.cpp:14:
/nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.hxx:935:10: note: candidate: 'bool lok::Document::renderNextSlideLayer(unsigned char*, bool*, double*, char**)'
  935 |     bool renderNextSlideLayer(unsigned char* pBuffer, bool* bIsBitmapLayer, double* pScale, char** pJsonMessage)
      |          ^~~~~~~~~~~~~~~~~~~~
/nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.hxx:935:10: note:   candidate expects 4 arguments, 3 provided
kit/ChildSession.cpp: In member function 'bool ChildSession::renderSlide(const StringVector&)':
kit/ChildSession.cpp:2285:59: error: no matching function for call to 'lok::Document::createSlideRenderer(int&, unsigned int*, unsigned int*, bool&, bool&)'
 2285 |     bool success = getLOKitDocument()->createSlideRenderer(part,
      |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
 2286 |                                                            &bufferWidth, &bufferHeight,
      |                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2287 |                                                            renderBackground, renderMasterPage);
      |                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.hxx:919:10: note: candidate: 'bool lok::Document::createSlideRenderer(const char*, int, unsigned int*, unsigned int*, bool, bool)'
  919 |     bool createSlideRenderer(
      |          ^~~~~~~~~~~~~~~~~~~
/nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.hxx:919:10: note:   candidate expects 6 arguments, 5 provided
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20250215.8bb3716`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/home/ambroisie/.config/nix/inputs/nixpkgs`

### Notify maintainers

@xzfc

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394999
