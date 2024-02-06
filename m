From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pkl
Date: Tue, 06 Feb 2024 01:40:03 +0000
Message-ID: <286104.c1928619241@nixpkgs.nixlore.dev>
In-Reply-To: <286104@nixpkgs.nixlore.dev>
References: <286104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286104#issuecomment-1928619241
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments when trying to package it. I did manage to easily build jpkl in a nix shell with:
```sh
nix shell nixpkgs#gradle_7 nixpkgs#jdk17
gradle build
./pkl-cli/build/executable/jpkl
```

What seems to indicate that it would not be hard to package it with the available nixpkgs packages.*

However, I was not so lucky with the native build, that I believe would be preferable. It depends on graalvm for jdk 11, while the currently available package in nixpkgs is graalvm for jdk 21. The project tries to download graalvm itself, however it is a dynamic linked binary and thus does not work in NixOS. I just removed the download function from the gradle settings, and used the nixpkgs package from 23.05. Like so:

```sh
nix shell nixpkgs#gradle_7 nixpkgs#jdk17 github:nixos/nixpkgs/23.05#graalvm11-ce
gradle nativeBuild
./pkl-cli/build/executable/pkl-linux-amd64
```

So it is easily buildable, but only if using packages from 23.05, that I believe would not be acceptable... More so because of the reason graalvm11-ce got removed: https://github.com/oracle/graal/issues/5063 . Its support got dropped.

*Now, back to the java version (jpkl). After confirming it was buildable, I tried to make a derivation, but apparently packaging gradle projects is not so straight-forward. I did try looking for examples, but did not got much forward...
