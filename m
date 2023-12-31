From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: armitage
Date: Sun, 31 Dec 2023 00:11:18 +0000
Message-ID: <277816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277816
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A graphical cyber attack management tool for Metasploit.

**Metadata**

* homepage URL: https://github.com/r00t0v3rr1d3/armitage
* source URL: https://github.com/r00t0v3rr1d3/armitage
* license: bsd
* platforms: unix, linux, darwin

---

I paste a draft of `package.nix` for Armitage:
```nix
{ lib
, stdenv
, fetchFromGitHub
, fetchurl
, jdk11
, gradle_6
, metasploit
, postgresql
, runtimeShell
}:

stdenv.mkDerivation rec {
  pname = "armitage";
  version = "unstable-2022-12-06";

  src = fetchFromGitHub {
    owner = "r00t0v3rr1d3";
    repo = "armitage";
    rev = "991244e9a0c0fc9302e48c4e708347c315f78b13";
    hash = "sha256-0ik20wzE0cf6cC/HY6RwMHqkvqPFpZmOUyZyb5H3SHg=";
  };

  env = {
    JAVA_HOME = "${jdk11}";
    PATH = "${lib.makeBinPath [ jdk11 ]}";
  };

  preConfigure = ''
      for envs in ./package.sh \
            ./clean.sh; do
          substituteInPlace $envs \
                --replace /bin/bash ${runtimeShell}
      done
      substituteInPlace gradlew --replace '#!/usr/bin/env sh' '#!${runtimeShell}'
      substituteInPlace gradlew --replace 'exec "$JAVACMD" "$@"' 'exec ${gradle_6}/bin/gradle --offline --no-daemon -Dorg.gradle.java.home=${jdk11} assemble'
  '';

  buildInputs = [ jdk11 gradle_6 metasploit postgresql ];

  buildPhase = ''
    runHook preBuild
    export GRADLE_USER_HOME=$(mktemp -d)
    ./package.sh
    ./clean.sh
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/{bin,share}
    chmod +x bin/armitage
    ls -la
    cp -aR build/*.jar dist/unix/* "$out/share/armitage/"
    makeWrapper $out/share/armitage/bin/armitage $out/bin/${pname} \
      --set JAVA_HOME ${jdk11} \
      --prefix PATH : ${lib.makeBinPath [ jdk11 ]}
    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://github.com/r00t0v3rr1d3/armitage";
    description = "Metasploit GUI Frontend";
    maintainers = with maintainers; [ d3vil0p3r ];
    platforms = platforms.linux ++ platforms.darwin;
    license = licenses.bsd3;
  };
}
```
Note that `exec $JAVACMD "$@"` has been replaced because it tries to download `gradle-6.8-bin.zip` and nix build does not allow download from external sources without fetch.

The only missing thing is how to manage the missing cached versions of some jar dependencies (that cannot be downloaded because nix build does not allow downloads without fetch. The current error during building is, indeed:
```
Could not determine the dependencies of task ':armitage:jar'.
> Could not resolve all files for configuration ':armitage:compileClasspath'.
   > Could not resolve org.javassist:javassist:3.28.0-GA.
     Required by:
         project :armitage
      > No cached version of org.javassist:javassist:3.28.0-GA available for offline mode.
   > Could not resolve org.postgresql:postgresql:9.4.1212.
     Required by:
         project :armitage
      > No cached version of org.postgresql:postgresql:9.4.1212 available for offline mode.
   > Could not resolve org.msgpack:msgpack:0.6.12.
     Required by:
         project :armitage
      > No cached version of org.msgpack:msgpack:0.6.12 available for offline mode.
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277816
