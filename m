From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Wed, 21 Feb 2024 01:47:52 +0000
Message-ID: <290280.c1955719482@nixpkgs.nixlore.dev>
In-Reply-To: <290280@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#issuecomment-1955719482
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the unix and darwin builds are basically identical and windows isn't listed in supported platforms so just build with *unix* target
```nix
{ lib
, stdenv
, fetchurl
}:

let
  archiveUrl = url: "https://web.archive.org/web/20230802015002/${url}";
in
stdenv.mkDerivation (finalAttrs: {
  pname = "sbd";
  version = "1.37";

  src = fetchurl {
    url = archiveUrl "http://www.tigerteam.se/dl/sbd/sbd-${finalAttrs.version}.tar.gz";
    hash = "sha256-Qt5Q3PynV80DAXxuVqx6L4dTKgjnBDQjzSDZEf1kX10=";
  };

  makeFlags = [
    "CC=cc"
    "PREFIX=${placeholder "out"}"
  ];

  buildFlags = [
    "unix"
  ];

  meta = with lib; {
    description = "Netcat-clone, portable, offers strong encryption - features AES-128-CBC + HMAC-SHA1 encryption, program execution, choosing source port, continuous reconnection with delay and more";
    mainProgram = "sbd";
    homepage = archiveUrl "http://www.tigerteam.se/dl/sbd";
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ d3vil0p3r ];
    platforms = platforms.unix;
  };
})

```
