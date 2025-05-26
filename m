From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pencil2d: ffmpeg dependency missing
Date: Mon, 26 May 2025 08:10:43 +0000
Message-ID: <411051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411051
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

A Pencil2D developer here. Thanks for making this package available on NixOS. However, I noticed that it does not currently include ffmpeg as a dependency. The ffmpeg CLI tool should be considered a runtime dependency. The program will run without it, but essential import and export functionality will not work without it present in the PATH. 

### Steps to reproduce

**File Import**
1. Start a new project.
2. In the top menu go to File > Import > Movie Video
3. Select a short video in any common format to import.
4. An error dialog will come up indicating the import failed because it could not find ffmpeg.

**File Export**
1. Open a project or create a new project.
2. In the top menu go to File > Export > Movie.
3. Choose a path and press OK.
4. A generic error dialog will come up indicating the export failed. Some more details are printed to the console indicating the program is unable to find ffmpeg.

### Expected behaviour

Import and export features should not fail due to lack of ffmpeg

### Screenshots

![Error Dialog Example](https://github.com/user-attachments/assets/38900320-d24e-457b-873a-0721d757630d)

### Relevant log output

```console

```

### Additional context

I see that some packages have patches to change where programs look for ffmpeg. If that is needed here, you can find the relevant code to modify at [core_lib/src/util/util.cpp:ffmpegLocation()](https://github.com/pencil2d/pencil/blob/4513250b1d5b1a3676ec0e67b06b7a885ceaae39/core_lib/src/util/util.cpp#L93-L103).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05.802491.7c43f080a7f2"`
 - nixpkgs: `/nix/store/ch2ccimw448szzgnlbzzmlf8jx62lw6z-nixos-25.05.802491.7c43f080a7f2/nixos`

### Notify maintainers

@agvantibo-again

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411051
