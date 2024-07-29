From: "CDaut" <CDaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maltego not launching
Date: Mon, 29 Jul 2024 12:21:22 +0000
Message-ID: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846
X-GitHub-Login: CDaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when executing maltego the program does not launch. The following output & error message is produced instead:
```
java is /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/bin/java
found java executable in PATH
pwd: file:/nix/store/zhhb20183hm0vlwvlnqcdncxbipw3brc-maltego-4.7.0/share/maltego/maltego-ui/modules/ext/Java_Config_App.jar
install conf: /nix/store/zhhb20183hm0vlwvlnqcdncxbipw3brc-maltego-4.7.0/share/maltego/etc/maltego.conf
install version: v4.7.0
user conf: /home/<uname>/.maltego/v4.7.0/etc/maltego.conf
JAVA_HOME: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
current java: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/lib/openjdk
Exception in thread "main" java.lang.NullPointerException: Cannot read the array length because "<local8>" is null
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getExistingSearchPaths(UnixDetectJava.java:81)
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getPathsToTry(UnixDetectJava.java:69)
	at com.paterva.maltego.java.config.jre.DetectJavas.detectJavas(DetectJavas.java:32)
	at com.paterva.maltego.java.config.jre.JavaUtils.detectJavas(JavaUtils.java:29)
	at com.paterva.maltego.java.config.app.SilentDetector.go(SilentDetector.java:23)
	at com.paterva.maltego.java.config.app.JavaOptionsApp.main(JavaOptionsApp.java:47)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `export NIXPKGS_ALLOW_UNFREE=1`
2. `nix-shell -p maltego`
3. `maltego`

### Expected behavior
Maltego launches

### Notify maintainers
@emilytrau
@D3vil0p3r

### Metadata
```console
 clara@nixpad ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240721.68c9ed8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/afawjm6nv8m5aagkcqxlxgrr5qpyh6cm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330846
