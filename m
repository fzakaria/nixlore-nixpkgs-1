From: "okvik" <okvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nicstat
Date: Wed, 03 Jul 2024 21:03:21 +0000
Message-ID: <324060.c2207291017@nixpkgs.nixlore.dev>
In-Reply-To: <324060@nixpkgs.nixlore.dev>
References: <324060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324060#issuecomment-2207291017
X-GitHub-Login: okvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. I remember this tool from Solaris so gave it a shot. It's trivial to build if you ignore their build system and just compile it manually.

I don't want to PR and maintain this myself so here's the code. Feel free to go through the process of submitting it yourself if you so desire.

`pkgs/by-name/ni/nicstat/package.nix`
```
{ lib
, stdenv
, fetchFromGitHub
}:

stdenv.mkDerivation rec {
  pname = "nicstat";
  version = "unstable-2018-05-09";

  src = fetchFromGitHub {
    owner = "scotte";
    repo = "nicstat";
    rev = "1fbe28198b49a2062b0c928554f93db33cb288c3";
    hash = "sha256-7+11K9636dGeW0HaaH6OJF5Wy4CXYXfoaZOVfhHK6kg=";
  };

  buildPhase = ''
    runHook preBuild

    $CC -O2 nicstat.c -o nicstat

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -d "$out/bin"
    install -m 755 nicstat "$out/bin"

    install -d "$out/share/man/man1"
    install -m 644 nicstat.1 "$out/share/man/man1"

    runHook postInstall
  '';

  meta = with lib; {
    description = "Network traffic statistics utility for Solaris and Linux";
    homepage = "https://github.com/scotte/nicstat";
    changelog = "https://github.com/scotte/nicstat/blob/${src.rev}/ChangeLog.txt";
    license = licenses.artistic2;
    maintainers = with maintainers; [ ];
    mainProgram = "nicstat";
    platforms = platforms.linux;
  };
}
```
