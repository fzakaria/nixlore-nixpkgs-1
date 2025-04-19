From: "Green-Sky" <Green-Sky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdl3-image: disable STBI for more security and performance
Date: Sat, 19 Apr 2025 13:26:45 +0000
Message-ID: <400074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400074
X-GitHub-Login: Green-Sky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Currently, sdl3-image uses [stb_image](https://github.com/nothings/stb) for `png` and `jpeg` image loading.
stbi is nice for getting up fast on a new platform, or when you are in control of all of your files/assets.
But as they say themselfs:
> This project discusses security-relevant bugs in public in Github Issues and Pull Requests, and it may take significant time for security fixes to be implemented or merged. If this poses an unreasonable risk to your project, do not use stb libraries.

Not only that, but stbi is also slower at loading images and supports generally less features.

This should be easy to fix. Just add `-DSDLIMAGE_BACKEND_STB=OFF` and the `libpng` and `libjpeg` dependencies.

xref: https://github.com/NixOS/nixpkgs/pull/384531

### Expected behaviour

Use system libpng and libjpeg.


### Notify maintainers

@evysgarden 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400074
