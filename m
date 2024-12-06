From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frida-tools: No module named 'frida._frida'
Date: Fri, 06 Dec 2024 11:56:43 +0000
Message-ID: <353295.c2523048831@nixpkgs.nixlore.dev>
In-Reply-To: <353295@nixpkgs.nixlore.dev>
References: <353295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353295#issuecomment-2523048831
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at it and have been testing it out. Seems to be working without any issues. It just needs to be made "correct", and I haven't tested it on OSX.

PoC is here - https://github.com/eyJhb/nixpkgs/compare/NixOS%3Anixpkgs%3Amaster...frida-wheel-poc (seems to be working quite alright).

Might be a viable solution, as I've tried to package Frida from source (seen here https://gist.github.com/eyJhb/6a8908295ed477fe0b67cd48ac00e016 ), but there is A LOT of vendored packages, where the build tool has been replaced with meson, so you can't just override the `src = `, attribute in the packages in nixpkgs. 

Example of the vendored packages:

```
eyjhb@chronos /t/frida-gum (main)> cat releng/deps.toml | grep -i 'frida/'
url = "https://github.com/frida/ninja.git"
url = "https://github.com/frida/pkg-config.git"
url = "https://github.com/frida/vala.git"
url = "https://github.com/frida/libiconv.git"
url = "https://github.com/frida/zlib.git"
url = "https://github.com/frida/libffi.git"
url = "https://github.com/frida/pcre2.git"
url = "https://github.com/frida/selinux.git"
url = "https://github.com/frida/glib.git"
url = "https://github.com/frida/elfutils.git"
url = "https://github.com/frida/libdwarf.git"
url = "https://github.com/frida/xz.git"
url = "https://github.com/frida/brotli.git"
url = "https://github.com/frida/minizip-ng.git"
url = "https://github.com/frida/sqlite.git"
url = "https://github.com/frida/libunwind.git"
url = "https://github.com/frida/glib-networking.git"
url = "https://github.com/frida/libnice.git"
url = "https://github.com/frida/libusb.git"
url = "https://github.com/frida/lwip.git"
url = "https://github.com/frida/usrsctp.git"
url = "https://github.com/frida/libgee.git"
url = "https://github.com/frida/json-glib.git"
url = "https://github.com/frida/libpsl.git"
url = "https://github.com/frida/libxml2.git"
url = "https://github.com/frida/ngtcp2.git"
url = "https://github.com/frida/nghttp2.git"
url = "https://github.com/frida/libsoup.git"
url = "https://github.com/frida/capstone.git"
url = "https://github.com/frida/quickjs.git"
url = "https://github.com/frida/tinycc.git"
url = "https://github.com/frida/openssl.git"
url = "https://github.com/frida/v8.git"
url = "https://github.com/frida/libcxx.git"
```
