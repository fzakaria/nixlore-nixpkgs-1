From: "Dekker1" <Dekker1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizincide: 2.5.5 -> 2.7.6
Date: Wed, 17 Jan 2024 04:37:11 +0000
Message-ID: <265073.c1894925688@nixpkgs.nixlore.dev>
In-Reply-To: <265073@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073#issuecomment-1894925688
X-GitHub-Login: Dekker1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this PR has been stale for quite a while, but I really would hope that the MiniZincIDE would be updated soon.

Today, I actually added a flake to the MiniZincIDE, that uses the following package definition for MiniZinc 2.8.2, that seems to work correctly.

```nix
{ self, lib, stdenv, qt6, minizinc, makeWrapper, Cocoa }:

stdenv.mkDerivation rec {
  name = "minizinc-ide";

  src = self;
  nativeBuildInputs = [ qt6.qmake makeWrapper ];
  buildInputs = [ qt6.qtbase qt6.qtwebsockets ] ++ lib.optionals stdenv.isDarwin [ Cocoa ];
  dontWrapQtApps = true;

  executableLoc = if stdenv.isDarwin then "$out/bin/MiniZincIDE.app/Contents/MacOS/MiniZincIDE" else "$out/bin/MiniZincIDE";
  postInstall = ''
    wrapProgram ${executableLoc} --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} --set QT_QPA_PLATFORM_PLUGIN_PATH "${lib.makeBinPath [ qt6.qtbase ]}/../lib/qt-6/plugins/platforms"
  '';

  meta = with lib; {
    homepage = "https://www.minizinc.org/";
    description = "IDE for MiniZinc, a medium-level constraint modelling language";
    longDescription = ''
      MiniZinc is a medium-level constraint modelling
      language. It is high-level enough to express most
      constraint problems easily, but low-level enough
      that it can be mapped onto existing solvers easily and consistently.
      It is a subset of the higher-level language Zinc.
    '';
    license = licenses.mpl20;
    platforms = platforms.unix;
  };
}
```

Note that it now also works on MacOS and uses the correct Qt plugins
