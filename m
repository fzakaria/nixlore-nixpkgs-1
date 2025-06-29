From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ente-desktop: cannot generate thumbnails for raw pictures
Date: Sun, 29 Jun 2025 06:22:45 +0000
Message-ID: <420929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420929
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When uploading raw pictures to Ente, you cannot see them later.

### Steps to reproduce

1. Upload one raw picture. For example, you can download [the ARW provided here](https://discuss.pixls.us/t/would-love-to-see-how-you-handle-this-in-dt/50872).
2. Wait for it to finish.
3. Open it.

### Expected behaviour

Thumbnail properly generated, picture viewable

### Screenshots

I'm not showing any of my pictures here, but I promise the picture higlighted in red did actually have a thumbnail:

![Image](https://github.com/user-attachments/assets/43c4a3e7-9942-4bbe-b7cc-cd033bedba0c)

However, when opening it:

![Image](https://github.com/user-attachments/assets/98bc1f21-78f3-4363-b93b-a6032d15bf6b)

### Relevant log output
```console
Error occurred in handler for 'convertToJPEG': Error: Command failed: '/nix/store/kbcpd3lvjxpxz349sr74gjgcl366yl56-ente-desktop-1.7.11/share/ente-desktop/resources/vips' copy /tmp/ente/fVepQjxCI9 '/tmp/ente/H3espPe2UZ.jpeg'

(vips:7737): VIPS-WARNING **: 07:10:58.649: Unknown field with tag 50341 (0xc4a5) encountered
magickload: Magick: TIFF directory is missing required "ImageLength" field. `MissingRequired' @ error/tiff.c/TIFFErrors/574 (null)

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12) {
  code: 1,
  killed: false,
  signal: null,
  cmd: "'/nix/store/kbcpd3lvjxpxz349sr74gjgcl366yl56-ente-desktop-1.7.11/share/ente-desktop/resources/vips' copy /tmp/ente/fVepQjxCI9 '/tmp/ente/H3espPe2UZ.jpeg'",
  stdout: '',
  stderr: '\n' +
    '(vips:7737): VIPS-WARNING **: 07:10:58.649: Unknown field with tag 50341 (0xc4a5) encountered\n' +
    'magickload: Magick: TIFF directory is missing required "ImageLength" field. `MissingRequired\' @ error/tiff.c/TIFFErrors/574 (null)\n'
}
Error occurred in handler for 'convertToJPEG': Error: Command failed: '/nix/store/kbcpd3lvjxpxz349sr74gjgcl366yl56-ente-desktop-1.7.11/share/ente-desktop/resources/vips' copy /tmp/ente/XpGz0MXdL1 '/tmp/ente/mEM2A6f4nP.jpeg'

(vips:7744): VIPS-WARNING **: 07:11:03.150: Unknown field with tag 50341 (0xc4a5) encountered
magickload: Magick: TIFF directory is missing required "ImageLength" field. `MissingRequired' @ error/tiff.c/TIFFErrors/574 (null)

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12) {
  code: 1,
  killed: false,
  signal: null,
  cmd: "'/nix/store/kbcpd3lvjxpxz349sr74gjgcl366yl56-ente-desktop-1.7.11/share/ente-desktop/resources/vips' copy /tmp/ente/XpGz0MXdL1 '/tmp/ente/mEM2A6f4nP.jpeg'",
  stdout: '',
  stderr: '\n' +
    '(vips:7744): VIPS-WARNING **: 07:11:03.150: Unknown field with tag 50341 (0xc4a5) encountered\n' +
    'magickload: Magick: TIFF directory is missing required "ImageLength" field. `MissingRequired\' @ error/tiff.c/TIFFErrors/574 (null)\n'
}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-zen1, NixOS, 25.05 (Warbler), 25.05.20250609.88331c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1148rpggkwng15isy82ikww5kbxk8dl6-source`

### Notify maintainers

@pinpox @yuyuyureka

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420929
