From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maltego not launching
Date: Tue, 30 Jul 2024 13:22:16 +0000
Message-ID: <330846.c2258340729@nixpkgs.nixlore.dev>
In-Reply-To: <330846@nixpkgs.nixlore.dev>
References: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846#issuecomment-2258340729
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't start maltego, not even from `nixos-unstable-small`:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/nixos-unstable-small#maltego --impure  
java is /nix/store/00qkmlz3vcydw9si4k3lzsrslpqbcprr-openjdk-21.0.3+9/bin/java
found java executable in PATH
pwd: file:/nix/store/z91fsxw6v3r1fq58g80inpghzvspm8h5-maltego-4.7.0/share/maltego/maltego-ui/modules/ext/Java_Config_App.jar
install conf: /nix/store/z91fsxw6v3r1fq58g80inpghzvspm8h5-maltego-4.7.0/share/maltego/etc/maltego.conf
install version: v4.7.0
user conf: /home/e1mo/.maltego/v4.7.0/etc/maltego.conf
JAVA_HOME: /nix/store/00qkmlz3vcydw9si4k3lzsrslpqbcprr-openjdk-21.0.3+9
current java: /nix/store/00qkmlz3vcydw9si4k3lzsrslpqbcprr-openjdk-21.0.3+9/lib/openjdk
Exception in thread "main" java.lang.NullPointerException: Cannot read the array length because "<local8>" is null
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getExistingSearchPaths(UnixDetectJava.java:81)
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getPathsToTry(UnixDetectJava.java:69)
	at com.paterva.maltego.java.config.jre.DetectJavas.detectJavas(DetectJavas.java:32)
	at com.paterva.maltego.java.config.jre.JavaUtils.detectJavas(JavaUtils.java:29)
	at com.paterva.maltego.java.config.app.SilentDetector.go(SilentDetector.java:23)
	at com.paterva.maltego.java.config.app.JavaOptionsApp.main(JavaOptionsApp.java:47)
```
System info & flake metadata:
```
$ nix run nixpkgs#nix-info -- -m                                       
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/200d07cvmkk76k0p1x4wp4b5w8xifjc6-source`
$ nix flake metadata github:nixos/nixpkgs/nixos-unstable-small                             
Resolved URL:  github:nixos/nixpkgs/nixos-unstable-small
Locked URL:    github:nixos/nixpkgs/3fcada1050e3820241590679838954bacf7d38f8
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/7s8i2s2sxblmlavgk3jwna1600kpw84g-source
Revision:      3fcada1050e3820241590679838954bacf7d38f8
Last modified: 2024-07-30 05:14:16
```
