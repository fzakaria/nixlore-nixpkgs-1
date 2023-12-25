From: "Hakky54" <Hakky54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 19:41:39 +0000
Message-ID: <276299.c1869097447@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1869097447
X-GitHub-Login: Hakky54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Packaging prebuilt binaries is a thing one should, if possible, avoid on nixpkgs. This allows us to more properly manage dependencies, run unit tests, and there might also be an issue of transparency when using prebuilt stuff.

Ah, I see. Yes I understand it now.

> How does your prebuilt executable not need java? Does it bundle the JRE inside the executable?

I use GraalVM, which is an advanced JDK with Native Image compilation. So basically point my JAVA_HOME path to GraalVM  directory and run the command below. So it does not bundle the JRE. It populates all of the java statements and compiles it to machine code, so there is no need for a JRE and jar wrapper. The startup time is faster, also execution time...

So I run the following command and it will generate the prebuilt executables.
```
mvn clean install -Pnative-image
```

See also this script which I use to create the prebuilt executables: https://github.com/Hakky54/certificate-ripper/blob/master/script/build-native-executable-for-linux-amd64.sh Do you think it would be usefull for you?

For each OS you might need to install additional software next to GraalVM. For Linux it is:
```
sudo apt-get update && sudo apt-get install build-essential libz-dev zlib1g-dev -y
```
