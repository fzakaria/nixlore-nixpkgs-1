From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: Incomplete photo export in darktable-cli without OpenCL
Date: Sat, 03 May 2025 18:08:40 +0000
Message-ID: <403954.c2848740749@nixpkgs.nixlore.dev>
In-Reply-To: <403954@nixpkgs.nixlore.dev>
References: <403954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2848740749
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the report. Can you try exporting with hq mode enabled as noted in <https://github.com/darktable-org/darktable/issues/18127#issuecomment-2848731584>

`--hq true`

Thanks!

On May 3, 2025 9:18:22 AM PDT, mayjs ***@***.***> wrote:
>mayjs created an issue (NixOS/nixpkgs#403954)
>
>### Nixpkgs version
>
>- Unstable (25.05)
>
>### Describe the bug
>
>Disabling OpenCL when using `darktable-cli` or running `darktable-cli` without OpenCL available causes parts of the output images to be missing. The missing part of the image will just contain black pixels, forming a black bar at the bottom of the image.
>Exporting through the UI is not affected by this bug.
>
>I have found two workarounds so far:
>1. Disabling OpenMP using `-DUSE_OPENMP=OFF` in package.nix
>2. Switching to the clang stdenv and building darktable with clang
>
>It seems like something related to OpenMP and gcc is different on NixOS compared to other distributions.
>
>### Steps to reproduce
>
>1. Install darktable or create a shell with darktable
>2. Run `darktable-cli <IMAGE> export.jpg --core --disable-opencl`, replacing `<IMAGE>` with a path to some image
>3. Check if `export.jpg` matches the input image, it will have a black bar at the bottom.
>
>### Expected behaviour
>
>`export.jpg` should visually match the input image, no black bar should be present at the bottom
>
>### Screenshots
>
>![Image](https://github.com/user-attachments/assets/06f61074-a88c-47fc-997b-09fcba189cd4)
>
>### Relevant log output
>
>```console
>
>```
>
>### Additional context
>
>This issue was first raised on the darktable repository: https://github.com/darktable-org/darktable/issues/18127
>
>All affected users so far appear to be using NixOS and running the testsuite on other Linux distributions does not reproduce the error.
>
>### System metadata
>
> - system: `"x86_64-linux"`
> - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250429.46e634b`
> - multi-user?: `yes`
> - sandbox: `yes`
> - version: `nix-env (Nix) 2.28.2`
> - channels(root): `"nixos"`
> - channels(may): `"home-manager"`
> - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`
>
>### Notify maintainers
>
>@flosse @mrVanDalo @paperdigits @freyacodes
>
>---
>
>**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
>
>
>### I assert that this issue is relevant for Nixpkgs
>
>- [x] I assert that this is a bug and not a support request.
>- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
>- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
>
>### Is this issue important to you?
>
>Add a :+1: [reaction] to [issues you find important].
>
>[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
>[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
>
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/403954
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
