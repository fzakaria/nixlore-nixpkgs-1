From: "weiwen99" <weiwen99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm-ce: native image can not handle non ASCII file names in NixOS
Date: Mon, 08 Jan 2024 15:11:23 +0000
Message-ID: <279616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279616
X-GitHub-Login: weiwen99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After packaged a simple Java program which reads and writes files to graalvm native image, the generated program will always reads non ASCII characters in file names as `'������'` and writes as `'?????????????'`.

### Steps To Reproduce
the following Java codes can reproduce the issue.
Example.java:
```java
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;

public class Example {

	private static String dir = "/tmp/xyz";

	public static void main(String[] args) throws IOException {
		File filesList[] = new File("/tmp/xyz").listFiles();
		for (File file : filesList) {
		    System.out.println(file.getAbsolutePath());
		}
                 // will print:
                 // /tmp/xyz/������.txt
                 // /tmp/xyz/���������������������������.txt

		// Chinese
		writeFile("我可以吞下玻璃而不伤害身体"); // will create ????????????????????????????.txt
		// Japanese
		writeFile("正規表現は非常に役に立つツールテキストを操作することです");
		// Korean
		writeFile("정규 표현식은 매우 유용한 도구 텍스트를 조작하는 것입니다");
                // this will work fine
		System.out.println("我可以吞下玻璃而不伤害身体");
	}

	private static void writeFile(String name) throws IOException {
		Files.createDirectories(Paths.get(dir));
		String fileName = dir + "/" + name + ".txt";
		FileOutputStream outputStream = new FileOutputStream(fileName);
		outputStream.write(name.getBytes(StandardCharsets.UTF_8));
		outputStream.close();
	}
}
```

```console
~/simple $ rm -vfr Example.class && javac Example.java && native-image Example && rm -fr /tmp/xyz && mkdir -pv /tmp/xyz/ && touch /tmp/xyz/{中文.txt,正規表現は非常に役.txt} && ./example && ls /tmp/xyz
```

the above commands will produce output:
```console
/tmp/xyz/������.txt
/tmp/xyz/���������������������������.txt
我可以吞下玻璃而不伤害身体
'?? ???? ?? ??? ?? ???? ???? ????.txt'  ?????????????.txt  ????????????????????????????.txt  中文.txt  正規表現は非常に役.txt
```

this issue can be reproduced in both `NixOS 23.11` and `NixOS unstable`, but not in `NixOS 23.05` nor `Debian Sid`. 

and the javac works fine as the following:
```console
~/simple $ rm -vfr Example.class && javac Example.java && rm -fr /tmp/xyz && mkdir -pv /tmp/xyz/ && touch /tmp/xyz/{中文.txt,正規表現は非常に役.txt} && java -cp . Example && ls /tmp/xyz
removed 'Example.class'
mkdir: created directory '/tmp/xyz/'
/tmp/xyz/中文.txt
/tmp/xyz/正規表現は非常に役.txt
我可以吞下玻璃而不伤害身体
中文.txt  我可以吞下玻璃而不伤害身体.txt  正規表現は非常に役.txt  正規表現は非常に役に立つツールテキストを操作することです.txt   '정규 표현식은 매우 유용한 도구 텍스트를 조작하는 것입니다.txt'
```

this issue does not affect the file contents. in all cases the file contents are correct even the file names contain wrong characters.

### Expected behavior
the commands mentioned above should produce the following output:
```console
/tmp/xyz/正規表現は非常に役.txt
/tmp/xyz/中文.txt
我可以吞下玻璃而不伤害身体
'정규 표현식은 매우 유용한 도구 텍스트를 조작하는 것입니다.txt'   中文.txt   我可以吞下玻璃而不伤害身体.txt   正規表現は非常に役.txt   正規表現は非常に役に立つツールテキストを操作することです.txt
```

### Screenshots
in NixOS unstable:
![Screenshot from 2024-01-08 22-50-19](https://github.com/NixOS/nixpkgs/assets/3632932/f9f02b49-6ecf-43c5-a517-2274f099e6c7)

in Debian Sid:
![Screenshot from 2024-01-08 22-52-48](https://github.com/NixOS/nixpkgs/assets/3632932/50363183-9f40-4081-9d5f-526e1dce2e95)

### Additional context
NixOS:
```console
1@nixos ~/simple $ uname -a
Linux nixos 6.6.8 #1-NixOS SMP PREEMPT_DYNAMIC Wed Dec 20 16:02:07 UTC 2023 x86_64 GNU/Linux
1@nixos ~/simple $ java -version
openjdk version "21.0.1" 2023-10-17
OpenJDK Runtime Environment GraalVM CE 21.0.1+12.1 (build 21.0.1+12-jvmci-23.1-b19)
OpenJDK 64-Bit Server VM GraalVM CE 21.0.1+12.1 (build 21.0.1+12-jvmci-23.1-b19, mixed mode, sharing)
1@nixos ~/simple $ ldd /run/current-system/sw/bin/ls
        linux-vdso.so.1 (0x00007ffe5dd89000)
        libacl.so.1 => /nix/store/7zqx95qyg38fic8mzk0nxz06ag3jkh12-acl-2.3.1/lib/libacl.so.1 (0x00007efcde241000)
        libattr.so.1 => /nix/store/v3kjfcaysin90dqyna1rwgnxsf3pg7fz-attr-2.5.1/lib/libattr.so.1 (0x00007efcde239000)
        libgmp.so.10 => /nix/store/42xvz6zy0n46ihc4qbz3swmphrnnl7j5-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007efcde196000)
        libc.so.6 => /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libc.so.6 (0x00007efcddfae000)
        /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/ld-linux-x86-64.so.2 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib64/ld-linux-x86-64.so.2 (0x00007efcde24e000)
1@nixos ~ $ locale
LANG=en_US.UTF-8
LC_CTYPE=zh_CN.UTF-8
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```

Debian:
```console
➜  simple git:(main) ✗ uname -a
Linux Debian11 6.5.0-4-amd64 #1 SMP PREEMPT_DYNAMIC Debian 6.5.10-1 (2023-11-03) x86_64 GNU/Linux
➜  simple git:(main) ✗ java -version
openjdk version "21.0.1" 2023-10-17
OpenJDK Runtime Environment GraalVM CE 21.0.1+12.1 (build 21.0.1+12-jvmci-23.1-b19)
OpenJDK 64-Bit Server VM GraalVM CE 21.0.1+12.1 (build 21.0.1+12-jvmci-23.1-b19, mixed mode, sharing)
➜  simple git:(main) ✗ ldd -v /usr/bin/ls
        linux-vdso.so.1 (0x00007ffe42bcc000)
        libselinux.so.1 => /lib/x86_64-linux-gnu/libselinux.so.1 (0x00007f7f67d8c000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f7f67baa000)
        libpcre2-8.so.0 => /lib/x86_64-linux-gnu/libpcre2-8.so.0 (0x00007f7f67b0f000)
        /lib64/ld-linux-x86-64.so.2 (0x00007f7f67dfa000)

        Version information:
        /usr/bin/ls:
                libselinux.so.1 (LIBSELINUX_1.0) => /lib/x86_64-linux-gnu/libselinux.so.1
                libc.so.6 (GLIBC_2.28) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.14) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.33) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.16) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.17) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.4) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.26) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.34) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3.4) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.2.5) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3) => /lib/x86_64-linux-gnu/libc.so.6
        /lib/x86_64-linux-gnu/libselinux.so.1:
                ld-linux-x86-64.so.2 (GLIBC_2.3) => /lib64/ld-linux-x86-64.so.2
                libc.so.6 (GLIBC_2.14) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.8) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.4) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.7) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.33) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3.2) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.30) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.2.5) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.34) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3.4) => /lib/x86_64-linux-gnu/libc.so.6
        /lib/x86_64-linux-gnu/libc.so.6:
                ld-linux-x86-64.so.2 (GLIBC_2.2.5) => /lib64/ld-linux-x86-64.so.2
                ld-linux-x86-64.so.2 (GLIBC_2.3) => /lib64/ld-linux-x86-64.so.2
                ld-linux-x86-64.so.2 (GLIBC_PRIVATE) => /lib64/ld-linux-x86-64.so.2
        /lib/x86_64-linux-gnu/libpcre2-8.so.0:
                libc.so.6 (GLIBC_2.14) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3.4) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.4) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.2.5) => /lib/x86_64-linux-gnu/libc.so.6
                libc.so.6 (GLIBC_2.3) => /lib/x86_64-linux-gnu/libc.so.6
➜  simple git:(main) ✗ locale
LANG=en_US.UTF-8
LANGUAGE=
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC=zh_CN.UTF-8
LC_TIME=zh_CN.UTF-8
LC_COLLATE="en_US.UTF-8"
LC_MONETARY=zh_CN.UTF-8
LC_MESSAGES="en_US.UTF-8"
LC_PAPER=zh_CN.UTF-8
LC_NAME=zh_CN.UTF-8
LC_ADDRESS=zh_CN.UTF-8
LC_TELEPHONE=zh_CN.UTF-8
LC_MEASUREMENT=zh_CN.UTF-8
LC_IDENTIFICATION=zh_CN.UTF-8
LC_ALL=
```
### Notify maintainers

@bennyandresen @hlolli @babariviere 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20240106.46ae021`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(weiwen): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279616
