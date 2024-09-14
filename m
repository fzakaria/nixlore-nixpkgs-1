From: "gvvaughan" <gvvaughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Sat, 14 Sep 2024 23:44:39 +0000
Message-ID: <339236.c2351224343@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2351224343
X-GitHub-Login: gvvaughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this can be an issue with the rockspec.  However, I have no trouble downloading the lpeg tarball using curl, wget, or clicking the link with my browser from either the http:// or https:// protocols.

```bash
$ curl -o lpeg-1.1.0.tar.gz -L 'http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   266  100   266    0     0    391      0 --:--:-- --:--:-- --:--:--   391
100 78042  100 78042    0     0  38035      0  0:00:02  0:00:02 --:--:--  112k

$ ls -l
-rw-rw-r--@ 1 gvv  staff  78042 Sep 14 16:46 lpeg-1.1.0.tar.gz

$ md5sum lpeg-1.1.0.tar.gz 
842a538b403b5639510c9b6fffd2c75b  lpeg-1.1.0.tar.gz

$ rm -rf lpeg*

$ curl -o lpeg-1.1.0.tar.gz -L 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 78042  100 78042    0     0  73715      0  0:00:01  0:00:01 --:--:-- 73763

$ md5sum lpeg-1.1.0.tar.gz
842a538b403b5639510c9b6fffd2c75b  lpeg-1.1.0.tar.gz

$ ls -l
-rw-rw-r--@ 1 gvv  staff  78042 Sep 14 16:49 lpeg-1.1.0.tar.gz

$ luarocks install lpeg
Installing https://luarocks.org/lpeg-1.1.0-2.src.rock

lpeg 1.1.0-1 depends on lua >= 5.1 (5.4-1 provided by VM: success)
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lpcap.c -o lpcap.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lpcode.c -o lpcode.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lpcset.c -o lpcset.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lpprint.c -o lpprint.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lptree.c -o lptree.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc -O2 -fPIC -I/opt/homebrew/opt/lua/include/lua5.4 -c lpvm.c -o lpvm.o
env MACOSX_DEPLOYMENT_TARGET=11.0 gcc  -bundle -undefined dynamic_lookup -all_load -o /var/folders/_v/znckzrz53bd8nnkrzm09cf_80000gn/T/luarocks_build-LPeg-1.1.0-2--Cba67n/lpeg.so lpcap.o lpcode.o lpcset.o lpprint.o lptree.o lpvm.o
No existing manifest. Attempting to rebuild...
lpeg 1.1.0-2 is now installed in /opt/homebrew (license: MIT/X11)
```

Maybe nix-prefetch-url is tripping over 301's or has a bad root CA or something?
