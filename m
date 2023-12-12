From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 20:12:50 +0000
Message-ID: <273561.c1852734522@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852734522
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the backtrace from the crash contains `pyqt5-sip`, not `sip`: `/nix/store/4f6hnd85mk2s49g64bjlbdwmav9px2ay-python3.11-pyqt5-sip-12.11.0/lib/python3.11/site-packages/PyQt5/sip.cpython-311-x86_64-linux-gnu.so`.

I don't know what the difference is actually, but it could be that we have a problem with using different sip packages to build and to run the resulting binary. Running `python3 -c 'import sipbuild; print(sipbuild.__file__)'` prints `/nix/store/2qcdslc5g6p56ldrqfyid7liydylz31j-python3.11-sip-6.7.11/lib/python3.11/site-packages/sipbuild/__init__.py`, which is in a different package. (Don't mind the version, it's actually 6.8.1, I forgot to update package metadata).
