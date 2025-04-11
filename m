From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: STM32CubeProgrammer
Date: Fri, 11 Apr 2025 19:04:54 +0000
Message-ID: <355181.c2797808185@nixpkgs.nixlore.dev>
In-Reply-To: <355181@nixpkgs.nixlore.dev>
References: <355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355181#issuecomment-2797808185
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for figuring that out!  I was able to improve it a little bit and get `STM32_Programmer_CLI` working (no need to use a wrapper shell script).  Also, I removed the bundled version of Qt6 and some other big files that aren't needed.  Here is the key part of my build script:

```sh
unzip -q $src
installer-env auto-install.xml
mv tmpInst $out

rm -r $out/bin/jre $out/bin/STM32CubeProgrammerLauncher $out/bin/Utilities
rm $out/lib/libQt6* $out/lib/libicu*
addAutoPatchelfSearchPath $out/lib

autoPatchelf $out/bin/STM32_Programmer_CLI
autoPatchelf $out/lib/libSTLinkUSBDriver.so
```
