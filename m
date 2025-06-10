From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-identity-broker: fix runtime link errors, add sensible JVM memory & GC-options
Date: Tue, 10 Jun 2025 20:16:56 +0000
Message-ID: <413017.c2960478147@nixpkgs.nixlore.dev>
In-Reply-To: <413017@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017#issuecomment-2960478147
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In parallel, I was also trying to figure out how to make this package to work, ended up replacing the javafx jar completely:
> 
> ```nix
> {
>   stdenvNoCC,
>   lib,
>   dpkg,
>   fetchurl,
>   bash,
>   makeWrapper,
> 
>   jdk11,
>   jnr-posix,
>   openjfx17,
> }:
> let
>   javaVersion = jdk11;
> 
>   javaFx = openjfx17.override { withWebKit = true; };
>   javaFxModules = [
>     "base"
>     "controls"
>     "graphics"
>     "media"
>     "web"
>   ];
> 
>   classPath =
>     lib.concatMap (mod: [
>       "${javaFx}/modules_src/javafx.${mod}/module-info.java"
>       "${javaFx}/modules/javafx.${mod}"
>       "${javaFx}/modules_libs/javafx.${mod}"
>     ]) javaFxModules
>     ++ [ "${jnr-posix}/share/java/jnr-posix-${jnr-posix.version}.jar" ];
> 
>   baseLink = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/";
> in
> stdenvNoCC.mkDerivation rec {
>   pname = "microsoft-identity-broker";
>   version = "2.0.1";
> 
>   src = /home/soveu/deb/intune_project/microsoft-identity-broker_2.0.1_amd64.deb;
> 
>   # idk why microsoft wont let us download it...
>   # src = fetchurl {
>   #   url = "${baseLink}/m/${pname}/${pname}_${version}_amd64.deb";
>   #   hash = "";
>   # };
> 
>   nativeBuildInputs = [
>     javaFx
>     javaVersion
>     jnr-posix
> 
>     bash
>     makeWrapper
>     dpkg
>   ];
> 
>   buildInputs = [
>     javaFx
>     javaVersion
>     jnr-posix
>     bash
>   ];
> 
>   installPhase = ''
>     runHook preInstall
> 
>     # Broken library, remove it
>     rm opt/microsoft/identity-broker/lib/jnr-posix-3.1.4.jar
>     rm opt/microsoft/identity-broker/lib/javafx*
> 
>     # Copy files
>     mkdir -p $out/bin
>     cp -ra opt/microsoft/identity-broker/lib $out/
>     cp -ra usr/lib/systemd/ $out/lib/systemd/
>     mkdir $out/share/
>     cp -ra usr/share/dbus-1 $out/share/dbus-1
> 
>     classpath="${lib.concatStringsSep ":" classPath}"
>     for jar in $out/lib/*.jar; do
>       classpath="$classpath:$jar"
>     done
> 
>     makeWrapper \
>       "${javaVersion}/bin/java" \
>       "$out/bin/microsoft-identity-broker" \
>       --add-flags "-classpath $classpath" \
>       --add-flags "com.microsoft.identity.broker.service.IdentityBrokerService" \
>       --add-flags "-Djava.net.useSystemProxies=true" \
>       --add-flags "-Xmx256m -Xss256k -XX:+UseParallelGC -XX:ParallelGCThreads=1" \
>       --add-flags "-verbose"
> 
>     makeWrapper \
>       "${javaVersion}/bin/java" \
>       "$out/bin/microsoft-identity-device-broker" \
>       --add-flags "-classpath $classpath" \
>       --add-flags "com.microsoft.identity.broker.service.DeviceBrokerService" \
>       --add-flags "-Djava.net.useSystemProxies=true" \
>       --add-flags "-Xmx256m -Xss256k -XX:+UseParallelGC -XX:ParallelGCThreads=1" \
>       --add-flags "-verbose"
> 
>     substituteInPlace \
>       $out/share/dbus-1/services/com.microsoft.identity.broker1.service \
>       $out/share/dbus-1/system-services/com.microsoft.identity.devicebroker1.service \
>       $out/lib/systemd/user/microsoft-identity-broker.service \
>       $out/lib/systemd/system/microsoft-identity-device-broker.service \
>       --replace-quiet \
>         ExecStartPre=sh \
>         ExecStartPre=${bash}/bin/sh \
>       --replace-quiet \
>         ExecStartPre=!sh \
>         ExecStartPre=!${bash}/bin/sh \
>       --replace-quiet \
>         /opt/microsoft/identity-broker/bin/microsoft-identity-broker \
>         $out/bin/microsoft-identity-broker \
>       --replace-quiet \
>         /opt/microsoft/identity-broker/bin/microsoft-identity-device-broker \
>         $out/bin/microsoft-identity-device-broker
> 
>     runHook postInstall
>   '';
> 
>   meta = {
>     description = "Microsoft Authentication Broker for Linux";
>     homepage = "https://www.microsoft.com/";
>     # license = lib.licenses.unfree;
>     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>     platforms = [ "x86_64-linux" ];
>   };
> }
> ```
> 
> Though, the issue here still looks similar to what I have with your patch, so honestly idk what is going on with my setup. I'll maybe write more when I get back home (writing this from phone)

The approach for packaging this kind of ambiguous software is better to emulate the upstream package's environment, rather than going on our own.

I had a previous version where I compiled JDK 11 with JavaFX + WebKit. However, even though I made progress with that, it broke silently due to seemingly misaligned WebKit versions in the "Register device" section. Only after reverting and returning to the basics did I manage to get it working with the current approach, which more closely mimics the behavior of the original package by depending on system packages for the WebKit parts.

But glad to hear that you have this working as well now 👍 do you have a particular need for the `-Djava.net.useSystemProxies=true`?
