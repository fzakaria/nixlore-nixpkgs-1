From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Musescore 4 appimage (appimage-run & nix-ld): Could not load the Qt platform plugin "xcb"
Date: Sun, 06 Jul 2025 13:32:37 +0000
Message-ID: <294052.c3041529789@nixpkgs.nixlore.dev>
In-Reply-To: <294052@nixpkgs.nixlore.dev>
References: <294052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294052#issuecomment-3041529789
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal here is not just to run musescore, but to remove bugs in nix-ld and appimage-run: if musescore fails to run with these tools, there is likely many other possibly non nix-packaged programs that also fail to start.

So the bug seems to be partially solved now: I just tried with a recent NixOs and appimage-run works both with the latest musescore appimage but also with the 4.2.1 from https://github.com/musescore/MuseScore/releases/download/v4.2.1/MuseScore-4.2.1.240230938-x86_64.AppImage

**Sadly**, while the latest musescore also works with nix-ld, the 4.2.1 (working with appimage-run) does not start with nix-ld with this error:
```
[1536415:1536415:20250706,152526.249900:ERROR elf_dynamic_array_reader.h:61] tag not found
[1536415:1536415:20250706,152526.249918:ERROR elf_dynamic_array_reader.h:61] tag not found
[1536415:1536415:20250706,152526.249973:ERROR elf_dynamic_array_reader.h:61] tag not found
[1536415:1536420:20250706,152526.359358:ERROR http_transport_socket.cc:164] SSL_connect
[1536415:1536420:20250706,152526.359374:ERROR http_transport_socket.cc:572] SSLStream Initialize
/tmp/.mount_MuseScluxLk9/AppRun : ligne 26 : 1536404 Trace/breakpoint trap   (core dumped)"${APPDIR}/bin/mscore4portable" "$@"
```
I interpret this as a bug of nix-ld (again possibly targetting other binaries unrelated to musescore) that should be solved somehow. I may try to start a bug in nix-ld directly.
