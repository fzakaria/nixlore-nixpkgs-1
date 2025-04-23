From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 23 Apr 2025 13:31:43 +0000
Message-ID: <326102.c2824320919@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2824320919
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error

The `src` is not set properly and through some funky logic I haven't investigated its setting the source as a completely unrelated project, here's a fixed derivation (+typo fixing):

```nix
# taken from https://discourse.nixos.org/t/packaging-maven-project/47000
{ lib
, jre
, makeWrapper
, maven
, fetchFromGitLab
}:
let
  pname = "filius";
  version = "2.8.0";
in
maven.buildMavenPackage {
  inherit pname version;

  src = fetchFromGitLab {
    owner = "filius1";
    repo = pname;
    tag = "v${version}";
    hash = "sha256-edX0MinLrcd0T/geXMVpfJPrZZUnANgkScMxfFfJmmY=";
  };

  mvnHash = "sha256-6Qq/7vgA9bWQK+k66qORNwvLKMR1U5yb95DJMWaDq/k=";
  mvnParameters = "-Plinux";

  # tests want to create an X11 window which isn't often feasable
  doCheck = false;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -p $out/bin $out/share/${pname}
    cp -r ./target/* $out/share/${pname}

    makeWrapper ${jre}/bin/java $out/bin/${pname} \
      --set GTK_THEME Adwaita \
      --add-flags "-jar $out/share/${pname}/${pname}.jar"
  '';

  postInstall = ''
    install -Dm644 src/deb/application-filius-project.xml $out/share/mime/packages/application-filius-project.xml
    install -Dm444 src/deb/filius32.png $out/share/icons/hicolor/32x32/mimetypes/filius32.png

    install -Dm444 src/deb/filius32.png $out/share/icons/hicolor/32x32/apps/filius.png
  '';

  meta = {
    homepage = "https://gitlab.com/filius1/filius";
    downloadPage = "https://www.lernsoftware-filius.de/Herunterladen";
    description = "A Computer Network Simulator for Secondary Schools";
    longDescription = ''
      With the software tool Filius, you can design computer networks yourself,
      simulate the exchange of messages in them and thus explore their structure
      and functionality experimentally. The target group are learners at secondary
      level in general education schools. Filius enables learning activities that
      are designed to support discovery-based learning in particular.";
    '';
    license = with lib.licenses; [
      gpl2Only
      gpl3Only
    ];
    maintainers = with lib.maintainers; [
      annaaurora
      rcmlz
    ];
    platforms = lib.platforms.all;
    mainProgram = "filius";
  };
}
```

This gets the program built and running, but still needs some work to implement the desktop entry and whatnot
