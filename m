From: "atl-nick" <atl-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corretto build fails on macos
Date: Fri, 23 Feb 2024 12:18:12 +0000
Message-ID: <290341.c1961227641@nixpkgs.nixlore.dev>
In-Reply-To: <290341@nixpkgs.nixlore.dev>
References: <290341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290341#issuecomment-1961227641
X-GitHub-Login: atl-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this, @rollf.

It still fails as mentioned in the report with, `Failed to load native library 'libnative-platform.dylib' for Mac OS X aarch64`, if we don't set `GRADLE_USER_HOME` before running gradle. Others have reported this problem, e.g. [here](https://github.com/NixOS/nixpkgs/issues/34707), though I don't know why it only seems to affect the macos build in this case.

If I `export GRADLE_USER_HOME=$(mktemp -d)` then it gets a bit further but still ultimately fails with:
```sh
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.guess
Running phase: buildPhase

Welcome to Gradle 7.6.3!

Here are the highlights of this release:
 - Added support for Java 19.
 - Introduced `--rerun` flag for individual task rerun.
 - Improved dependency block for test suites to be strongly typed.
 - Added a pluggable system for Java toolchains provisioning.

For more details see https://docs.gradle.org/7.6.3/release-notes.html

> Task :prebuild:copyToolSrc
> Task :prebuild:buildTool
> Task :prebuild:generateJdkCacerts

> Task :prebuild:importAmazonCacerts
Importing keystore /private/tmp/nix-build-corretto-11.0.20.9.1.drv-1/source/amazon-cacerts to cacerts...
Entry for alias trustwaveglobalcertificationauthority successfully imported.
Entry for alias twcaglobalrootca successfully imported.
Entry for alias ucaglobalg2root successfully imported.
Entry for alias emsignrootca-g1 successfully imported.
Entry for alias gtsrootr4 successfully imported.
Entry for alias emsigneccrootca-g3 successfully imported.
Entry for alias gtsrootr3 successfully imported.
Entry for alias gtsrootr2 successfully imported.
Entry for alias globalsignrootr46 successfully imported.
Entry for alias gtsrootr1 successfully imported.
Entry for alias anfsecureserverrootca successfully imported.
Entry for alias oistewisekeyglobalrootgcca successfully imported.
Entry for alias izenpe.com successfully imported.
Entry for alias e-szignorootca2017 successfully imported.
Entry for alias tubitakkamusmsslkoksertifikasi-surum1 successfully imported.
Entry for alias acraizfnmt-rcm successfully imported.
Entry for alias oistewisekeyglobalrootgbca successfully imported.
Entry for alias atostrustedroot2011 successfully imported.
Entry for alias certumtrustedrootca successfully imported.
Entry for alias certsignrootca successfully imported.
Entry for alias naverglobalrootcertificationauthority successfully imported.
Entry for alias cfcaevroot successfully imported.
Entry for alias securesignrootca11 successfully imported.
Entry for alias accvraiz1 successfully imported.
Entry for alias microsoftrsarootcertificateauthority2017 successfully imported.
Entry for alias emsignrootca-c1 successfully imported.
Entry for alias gdcatrustauthr5root successfully imported.
Entry for alias emsigneccrootca-c3 successfully imported.
Entry for alias certsignrootcag2 successfully imported.
Entry for alias cadisigrootr2 successfully imported.
Entry for alias hongkongpostrootca3 successfully imported.
Entry for alias globaltrust2020 successfully imported.
Entry for alias microsofteccrootcertificateauthority2017 successfully imported.
Entry for alias secureglobalca successfully imported.
Entry for alias ucaextendedvalidationroot successfully imported.
Entry for alias trustwaveglobaleccp256certificationauthority successfully imported.
Entry for alias globalsignroote46 successfully imported.
Entry for alias microsece-szignorootca2009 successfully imported.
Entry for alias szafirrootca2 successfully imported.
Entry for alias autoridaddecertificacionfirmaprofesionalcifa62634068 successfully imported.
Entry for alias twcarootcertificationauthority successfully imported.
Entry for alias netlockarany(classgold)ftanstvny successfully imported.
Entry for alias trustwaveglobaleccp384certificationauthority successfully imported.
Entry for alias certumtrustednetworkca2 successfully imported.
Entry for alias certumec-384ca successfully imported.
Entry for alias comodocertificationauthority successfully imported.
Entry for alias certignarootca successfully imported.
Entry for alias ssl.comevrootcertificationauthorityecc successfully imported.
Entry for alias acraizfnmt-rcmservidoresseguros successfully imported.
Import command completed:  49 entries successfully imported, 0 entries failed or cancelled

Warning:
<certsignrootca> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<securesignrootca11> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<accvraiz1> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<secureglobalca> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<autoridaddecertificacionfirmaprofesionalcifa62634068> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<twcarootcertificationauthority> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.
<comodocertificationauthority> uses the SHA1withRSA signature algorithm which is considered a security risk. This algorithm will be disabled in a future update.

> Task :prebuild:copyCacerts
> Task :installers:mac:tar:copySource
> Task :openjdksrc:sourceDistributionTarball

> Task :installers:mac:tar:configureBuild FAILED
Runnable configure script is not present
Generating runnable configure script at /private/tmp/nix-build-corretto-11.0.20.9.1.drv-1/source/installers/mac/tar/corretto-build/buildRoot/build/.configure-support/generated-configure.sh

Autoconf is not found on the PATH, and AUTOCONF is not set.
You need autoconf to be able to generate a runnable configure script.
Error: Cannot find autoconf
```
I guess that error is caused by [this issue](https://bugs.openjdk.org/browse/JDK-8248158). (It seems to be fixed by adding `which` to `nativeBuildInputs`.) However, that leads to:
```
Runnable configure script is not present
Generating runnable configure script at /private/tmp/nix-build-corretto-11.0.20.9.1.drv-1/source/installers/mac/tar/corretto-build/buildRoot/build/.configure-support/generated-configure.sh
Using autoconf at /nix/store/fxx9fci30k4jwn60nk686q9zazgrk9s0-autoconf-2.72/bin/autoconf [autoconf (GNU Autoconf) 2.72]
configure: Configuration created at Fri Feb 23 11:38:05 UTC 2024.
...
checking if custom source is suppressed (openjdk-only)... no
checking which variant of the JDK to build... normal
checking which debug level to use... release
checking which variants of the JVM to build... server
checking if absolute paths should be allowed in the build output... no, release build
checking for sdk name...
configure: error: No xcodebuild tool and no system framework headers found, use --with-sysroot or --with-sdk-name to provide a path to a valid SDK
configure exiting with result code 1
```
Not sure where to go from there.
