From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 20:24:27 +0000
Message-ID: <273561.c1852749538@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852749538
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be that we have a problem with using different sip packages to build and to run the resulting binary.

This is most likely the cause. `PyQt5-sip` contains its own copy of `siplib.c`, the runtime that, among other things, parses arguments. NixOS' version 12.11.0 is old and doesn't support the `#` specifier introduced after sip 6.7.7. The code then popped off an argument, didn't understand the specifier, and skipped it, mangling the parsing state.

The issue can be fixed by updating `pyqt5_sip` in nixpkgs, but I think it's worth investigating how/why there are two sip versions and how to sync the versions. Should QGIS' own bindings even be using `PyQt5-sip`?

I also think upstream should add more runtime checks here. They version ABIs, but apparently never check them. Also, throwing an error on an unknown arg specifier would have saved us both some hours of debugging.
