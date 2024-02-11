From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Sun, 11 Feb 2024 12:37:19 +0000
Message-ID: <285505.c1937696305@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1937696305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`root` is not building anymore though:
```
...
-- Found OpenSSL: /nix/store/h24v1xs4i9l3k18ygxvs62361rl77804-openssl-3.0.13/lib/libcrypto.so (found version "3.0.13")  
-- Looking for XROOTD
-- Found Xrootd version num: 5.7-rc19800101 (setting -DROOTXRDVERS=5.7-rc19)
-- Setting OLDPACK TRUE
CMake Error at cmake/modules/SearchInstalledSoftware.cmake:994 (message):
  XROOTD not found.  Set environment variable XRDSYS to point to your XROOTD
  installation, or include the installation of XROOTD in the
  CMAKE_PREFIX_PATH.  Alternatively, you can also enable the option
  'builtin_xrootd' to build XROOTD internally
Call Stack (most recent call first):
  CMakeLists.txt:300 (include)


-- Configuring incomplete, errors occurred!
```

Do we have to adapt [those lines](https://github.com/NixOS/nixpkgs/blob/80e187287de0e1c7307cd3df4708a227425030b1/pkgs/applications/science/misc/root/default.nix#L205-L221) ?
