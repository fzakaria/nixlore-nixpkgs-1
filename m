From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 14:49:53 +0000
Message-ID: <334216.c2286448799@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2286448799
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe our `libpcsclite.pc` is messed up somehow?

The contents of our pkgconfig file is below ~~I wonder if that libdir line should really end `lib/PCSC` in order for it to work, or at least it should say `Libs: -L${libdir}/PCSC -lpcsclite` - is that something we could just patch in the postInstall~~

Edit: doh, the include line is fine, my suggestion is definitely not going to fix - but that does leave me stumped as to why the YubiHSM shell build fails.


```
prefix=/nix/store/0v1qyxisn7hhf63wg3c6kpc7dwhcn90w-pcsclite-2.2.3
includedir=/nix/store/rr2bj6yaa3xn23bakcrhsz756vawyzb0-pcsclite-2.2.3-dev/include
libdir=/nix/store/9pb5dql4fnbdrq8wsjan0la13b2hwgi0-pcsclite-2.2.3-lib/lib

usbdropdir=/var/lib/pcsc/drivers
serialconfdir=/etc/reader.conf.d

Name: PCSC Lite
Description: PC/SC smart card interface
Version: 2.2.3
Libs: -L${libdir} -lpcsclite
Libs.private: -pthread
Cflags: -I${includedir}/PCSC
```
