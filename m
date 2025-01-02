From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vendor-reset packages should includ the udev rules
Date: Thu, 02 Jan 2025 11:36:03 +0000
Message-ID: <332270.c2567640688@nixpkgs.nixlore.dev>
In-Reply-To: <332270@nixpkgs.nixlore.dev>
References: <332270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332270#issuecomment-2567640688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I made a custom package for myself in order to include the udev rules.

Here it is:
```
{ lib
, stdenv
, fetchurl
}:

stdenv.mkDerivation rec {
  pname = "vendor-reset-udev-rules";
  version = "0.1.0";

  udevRules = fetchurl {
    url = "https://raw.githubusercontent.com/gnif/vendor-reset/refs/heads/master/udev/99-vendor-reset.rules";
    hash = "sha256-uwV640EdOTjkidjgqKQmKkgD2z31JxhZCoeeZTcLqok=";
  };

  dontUnpack = true;

  installPhase = ''
     cp ${udevRules} 99-vendor-reset.rules
     mkdir -p $out/lib/udev/rules.d
     cp 99-vendor-reset.rules $out/lib/udev/rules.d/99-vendor-reset.rules
  '';

  meta = with lib; {
    homepage = "https://github.com/gnif/vendor-reset";
    description = "Rules to ensure vendor-reset is loaded and the reset_method for our devices is set to 'device_specific' for kernel 5.15+";
    platforms = platforms.linux;
    license = licenses.gpl2Only;
    maintainers = with maintainers; [ vonixxx ];
  };
}
```
