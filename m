From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sat, 22 Mar 2025 15:45:17 +0000
Message-ID: <326102.c2745326907@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2745326907
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this one: https://discourse.nixos.org/t/packaging-maven-project/47000  - apparently it is possible to package Filius using maven.

When using the code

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
    rev = "${pname}-${version}";
    hash = "sha256-rRttA5H0A0c44loBzbKH7Waoted3IsOgxGCD2VM0U/Q=";
  };

  mvnHash = "sha256-/upQzsx0NwcHeT4eVACsQpJKWmDGBHtMnGHd1BlqtBM=";

  # tests want to create an X11 window which isn't often feasable
  doCheck = false;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -p $out/bin $out/share/${pname}
    install -Dm644 ./target/{pname}.jar $out/share/${pname}

    makeWrapper ${jre}/bin/java $out/bin/${pname} \
      --add-flags "-jar $out/share/${pname}/${pname}.jar"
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

I get this error

```bash
[ERROR] Failed to execute goal on project jd-lib: Could not resolve dependencies for project com.github.kwart.jd:jd-lib:jar:1.2.1
[ERROR] dependency: org.jd:jd-core:jar:1.1.3 (compile)
[ERROR]         Could not find artifact org.jd:jd-core:jar:1.1.3 in JCenter (https://jcenter.bintray.com/)
[ERROR]         Could not find artifact org.jd:jd-core:jar:1.1.3 in central (https://repo.maven.apache.org/maven2)
```

Getting Filius up and running seems to be a time eating rabbit hole ...
