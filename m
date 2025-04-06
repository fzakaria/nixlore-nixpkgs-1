From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Sun, 06 Apr 2025 09:07:14 +0000
Message-ID: <394620.c2781320624@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2781320624
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to use `@rpath/*` instead of the absolute path broke gtkwave (and in turn yosys) on Darwin.

I don't think the install name having `.check` at the end of it is what was actually making this unreproducible: the part of the diff that shows `.check` is `otool` regurgitating its input file path, not printing something that was actually stored in the binary. This is the actual difference I see:
```
│ │   --- /nix/store/lxs308hysy5fb4mxmd2ns8rhn58nxp3c-judy-1.0.5/lib/libJudy.1.dylib
│ ├── +++ /nix/store/lxs308hysy5fb4mxmd2ns8rhn58nxp3c-judy-1.0.5.check/lib/libJudy.1.dylib
│ │ ├── arm64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit arm64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|NO_REEXPORTED_DYLIBS>
│ │ │ @@ -20238,16 +20238,16 @@
│ │ │  0004f0d0: 0000 0018 0000 0000 fade 0c02 0000 0a68  ...............h
│ │ │  0004f0e0: 0002 0400 0002 0002 0000 0068 0000 0058  ...........h...X
│ │ │  0004f0f0: 0000 0000 0000 0050 0004 f0c0 2002 000c  .......P.... ...
│ │ │  0004f100: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0004f110: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0004f120: 0000 0000 0004 4000 0000 0000 0000 0000  ......@.........
│ │ │  0004f130: 6c69 624a 7564 792e 312e 6479 6c69 6200  libJudy.1.dylib.
│ │ │ +0004f140: 2b85 df19 6b20 5e47 0aae 00d1 815b 8f5c  +...k ^G.....[.\
│ │ │ +0004f150: 0489 52b9 100e d754 c9eb 1a5c ad0b 6600  ..R....T...\..f.
│ │ │ -0004f140: 71c4 de69 8349 09fa 18a8 aaf9 792e ec96  q..i.I......y...
│ │ │ -0004f150: 083d 77fa f19c 102c 7c8a 51f9 0a81 c99b  .=w....,|.Q.....
│ │ │  0004f160: ad7f acb2 586f c6e9 66c0 04d7 d1d1 6b02  ....Xo..f.....k.
│ │ │  0004f170: 4f58 05ff 7cb4 7c7a 85da bd8b 4889 2ca7  OX..|.|z....H.,.
│ │ │  0004f180: ad7f acb2 586f c6e9 66c0 04d7 d1d1 6b02  ....Xo..f.....k.
│ │ │  0004f190: 4f58 05ff 7cb4 7c7a 85da bd8b 4889 2ca7  OX..|.|z....H.,.
│ │ │  0004f1a0: 8b39 aa0f 2f76 bcc3 52a5 56ff 323a 8d27  .9../v..R.V.2:.'
│ │ │  0004f1b0: e355 7207 08bd 6909 bc85 155a a544 80e4  .Ur...i....Z.D..
│ │ │  0004f1c0: 89d3 8793 0bdf 587b dc41 a2bb 831b 720d  ......X{.A....r.
│ │ ├── stat {}
```
But for some reason, setting the install name does indeed fix it.
