From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-desktop: cannot generate thumbnails for raw pictures
Date: Wed, 02 Jul 2025 10:52:11 +0000
Message-ID: <420929.c3027394760@nixpkgs.nixlore.dev>
In-Reply-To: <420929@nixpkgs.nixlore.dev>
References: <420929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420929#issuecomment-3027394760
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it with the flatpak and appimage versions and it seems the thumbnail also failed to generate:

![Image](https://github.com/user-attachments/assets/41a7b551-6c76-4d74-980c-928f72e80bd1)
```
Error occurred in handler for 'generateImageThumbnail': Error: Command failed: /app/ente/resources/vips thumbnail '/run/user/1000/doc/fc8f16d2/_DSC9009.ARW' '/run/user/1000/app/io.ente.photos/ente/PVZn3Mm4BI.jpeg[Q=70]' 720

(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 513 (0x201) encountered

(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 514 (0x202) encountered

(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 50341 (0xc4a5) encountered
VipsForeignLoad: "/run/user/1000/doc/fc8f16d2/_DSC9009.ARW" is not a known file format

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at ChildProcess._handle.onexit (node:internal/child_process:304:5) {
  code: 1,
  killed: false,
  signal: null,
  cmd: "/app/ente/resources/vips thumbnail '/run/user/1000/doc/fc8f16d2/_DSC9009.ARW' '/run/user/1000/app/io.ente.photos/ente/PVZn3Mm4BI.jpeg[Q=70]' 720",
  stdout: '',
  stderr: '\n' +
    '(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 513 (0x201) encountered\n' +
    '\n' +
    '(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 514 (0x202) encountered\n' +
    '\n' +
    '(vips:144): VIPS-WARNING **: 11:49:51.558: Unknown field with tag 50341 (0xc4a5) encountered\n' +
    'VipsForeignLoad: "/run/user/1000/doc/fc8f16d2/_DSC9009.ARW" is not a known file format\n'
}
Error occurred in handler for 'convertToJPEG': Error: Command failed: /app/ente/resources/vips copy '/run/user/1000/app/io.ente.photos/ente/t5amzqDSOO' '/run/user/1000/app/io.ente.photos/ente/jNNJMfXV6f.jpeg'

(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 513 (0x201) encountered

(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 514 (0x202) encountered

(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 50341 (0xc4a5) encountered
VipsForeignLoad: "/run/user/1000/app/io.ente.photos/ente/t5amzqDSOO" is not a known file format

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
  cmd: "/app/ente/resources/vips copy '/run/user/1000/app/io.ente.photos/ente/t5amzqDSOO' '/run/user/1000/app/io.ente.photos/ente/jNNJMfXV6f.jpeg'",
  stdout: '',
  stderr: '\n' +
    '(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 513 (0x201) encountered\n' +
    '\n' +
    '(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 514 (0x202) encountered\n' +
    '\n' +
    '(vips:146): VIPS-WARNING **: 11:50:28.797: Unknown field with tag 50341 (0xc4a5) encountered\n' +
    'VipsForeignLoad: "/run/user/1000/app/io.ente.photos/ente/t5amzqDSOO" is not a known file format\n'
}
```
So, maybe you're right and it doesn't support RAW thumbnailing. I'll ask upstream then.
