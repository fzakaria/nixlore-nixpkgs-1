From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 13:25:47 +0000
Message-ID: <276997.c1871177701@nixpkgs.nixlore.dev>
In-Reply-To: <276997@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#issuecomment-1871177701
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Application is not working if tested through `nixpkgs-review`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-276997-1]$ ./results/maltego/bin/maltego
java is /nix/store/hxbq5qcdbqyy86zc5k2sz8ln2af4vmw0-openjdk-19.0.2+7/bin/java
found java executable in PATH
pwd: file:/nix/store/50ggqj4xlw6d8zzm3hpibcr0ncbzgcaf-maltego-4.6.0/share/maltego/maltego-ui/modules/ext/Java_Config_App.jar
install conf: /nix/store/50ggqj4xlw6d8zzm3hpibcr0ncbzgcaf-maltego-4.6.0/share/maltego/etc/maltego.conf
install version: v4.6.0
user conf: /home/vlore/.maltego/v4.6.0/etc/maltego.conf
JAVA_HOME: /nix/store/hxbq5qcdbqyy86zc5k2sz8ln2af4vmw0-openjdk-19.0.2+7
current java: /nix/store/hxbq5qcdbqyy86zc5k2sz8ln2af4vmw0-openjdk-19.0.2+7/lib/openjdk
Exception in thread "main" java.lang.NullPointerException: Cannot read the array length because "<local8>" is null
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getExistingSearchPaths(UnixDetectJava.java:81)
	at com.paterva.maltego.java.config.jre.unix.UnixDetectJava.getPathsToTry(UnixDetectJava.java:69)
	at com.paterva.maltego.java.config.jre.DetectJavas.detectJavas(DetectJavas.java:32)
	at com.paterva.maltego.java.config.jre.JavaUtils.detectJavas(JavaUtils.java:29)
	at com.paterva.maltego.java.config.app.SilentDetector.go(SilentDetector.java:23)
	at com.paterva.maltego.java.config.app.JavaOptionsApp.main(JavaOptionsApp.java:47)
```
