From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Thu, 02 May 2024 17:03:41 +0000
Message-ID: <307983.c2091077608@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2091077608
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your help and guidance!

> You are on linux x86_64, right?

Yes!
Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`

> This is the exact flake.nix I'm using: https://gist.github.com/FlafyDev/61fa569a4675d04b295a3744b4cfb25b
>
> I've locked the inputs. It works for me on linux x86_64.
>
> Do we get the same drv file?
>
> ```
> ❯ nix eval .#devShells.x86_64-linux.default.drvPath
> "/nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv"
> ```
Yes!

> And can you build it?
>
> ```
> ❯ nix build .#devShells.x86_64-linux.default && realpath result
> /nix/store/lbyfk2znsyls88d6fyylc3icffcf1jph-nix-shell
> ```
NOPE :(
```
$ nix build .#devShells.x86_64-linux.default && realpath result
error: builder for '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv.chroot/nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev'
error: 1 dependencies of derivation '/nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv' failed to build
```Aaargh! Not as determinstically reproducable as I thought :/

~I've found some Interesting error building in verbose though:~
 Output
```
nix build .#devShells.x86_64-linux.default --verbose -L --show-trace  && realpath result
these 11 derivations will be built:
  /nix/store/fn215hqsi1pby3fq2fw6gb891gng76hn-android-sdk-platform-tools-33.0.3.drv
  /nix/store/3pdr4hzaddf47b12g41wzwn4s7p74aml-androidsdk-tools.drv
  /nix/store/54iki17xsba7p647f5h56pcxxgrc717m-android-sdk-platforms-31.drv
  /nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv
  /nix/store/5zzf0vjlb3szc18r2w0wqn7qb53m18qi-android-sdk-build-tools-34.0.0.drv
  /nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv
  /nix/store/a4r0b2gxc7ni1zmzmbbkafh2b4v51ski-android-sdk-platforms-30.drv
  /nix/store/gjib35s244mxhlshyd08582sb3xasygc-android-sdk-platforms-33.drv
  /nix/store/vnb5m30fnmh9jfwy9xy0mmqkvzvxs338-commandlinetools-linux-11479570_latest.zip.drv
  /nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv
  /nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv
building '/nix/store/fn215hqsi1pby3fq2fw6gb891gng76hn-android-sdk-platform-tools-33.0.3.drv'...
building '/nix/store/a4r0b2gxc7ni1zmzmbbkafh2b4v51ski-android-sdk-platforms-30.drv'...
building '/nix/store/54iki17xsba7p647f5h56pcxxgrc717m-android-sdk-platforms-31.drv'...
building '/nix/store/gjib35s244mxhlshyd08582sb3xasygc-android-sdk-platforms-33.drv'...
building '/nix/store/vnb5m30fnmh9jfwy9xy0mmqkvzvxs338-commandlinetools-linux-11479570_latest.zip.drv'...
building '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv'...
android-sdk-platform-tools> Running phase: unpackPhase
android-sdk-platform-tools> unpacking source archive /nix/store/vhz1z6l82145m206kxh9m0k60cncr9ij-platform-tools_r33.0.3-linux.zip
android-sdk-platforms> Running phase: unpackPhase
android-sdk-platforms> unpacking source archive /nix/store/57bgx1z0vx39dvj31xpylssbzc8didz5-platform-30_r03.zip
android-sdk-platforms> Running phase: unpackPhase
android-sdk-platforms> unpacking source archive /nix/store/vg4fcnw1d8psna1wws654p5xzwm2vy7a-platform-31_r01.zip
android-sdk-platforms> Running phase: unpackPhase
android-sdk-platforms> unpacking source archive /nix/store/xx8ywnjyz0dqx87fqh9hzfsa07a505sj-platform-33-ext3_r03.zip
error: builder for '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv.chroot/nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev'
error: 1 dependencies of derivation '/nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-android-sdk-platform-tools-33.0.3.drv-2/extractedzip-0/platform-tools': Directory not empty
error: 1 dependencies of derivation '/nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv' failed to build
```
~I'll empty that tmp directory and see if it rebuilds then, in case it does i'll open a corresponding issue complaining about it ;)~
Edit: nope didnt help

---

In case the contents of the `drv`s in the stack trace are important and or diff to yours, here they are:
.drv contents
$ nix derivation show .#devShells.x86_64-linux.default
```
{
  "/nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
    "env": {
      "ANDROID_HOME": "/nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk/libexec/android-sdk",
      "ANDROID_SDK_ROOT": "/nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk/libexec/android-sdk",
      "GRADLE_OPTS": "-Dorg.gradle.project.android.aapt2FromMavenOverride=/nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk/libexec/android-sdk/build-tools/34.0.0/aapt2",
      "__structuredAttrs": "",
      "buildInputs": "/nix/store/v3pwqhl88vsk7wrmr9whbsi9jhqnqfm5-flutter-wrapped-3.19.0-sdk-links /nix/store/39nq7p6jcm9m3xqqm99skwmgsqw4pbbg-pkg-config-wrapper-0.29.2 /nix/store/n7ckcm50qcfnb4m81y8xl0vhzcbnaidg-openjdk-17.0.7+7 /nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk /nix/store/2yzhq11r5hvsya017x0c6yjd4apx4d3g-android-tools-34.0.5",
      "buildPhase": "{ echo \"------------------------------------------------------------\";\n  echo \" WARNING: the existence of this path is not guaranteed.\";\n  echo \" It is an internal implementation detail for pkgs.mkShell.\";\n  echo \"------------------------------------------------------------\";\n  echo;\n  # Record all build inputs as runtime dependencies\n  export;\n} >> \"$out\"\n",
      "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "mesonFlags": "",
      "name": "nix-shell",
      "nativeBuildInputs": "",
      "out": "/nix/store/lbyfk2znsyls88d6fyylc3icffcf1jph-nix-shell",
      "outputs": "out",
      "patches": "",
      "phases": "buildPhase",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "shellHook": "",
      "stdenv": "/nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux"
    },
    "inputDrvs": {
      "/nix/store/09bs4iiqlddgrj52w5nwwsrrhdxmv96z-pkg-config-wrapper-0.29.2.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/96j7mvs5427kbfbg02zbf3586gnsr7b6-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/ifzcx6cablilqqilj6d2kj58pn6a56dk-openjdk-17.0.7+7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/jnm2249gyarbs1nir7mzam257fgamrpf-bash-5.2p26.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/pb99x4xwj6q42v447p7k6dwxmm713p76-flutter-wrapped-3.19.0-sdk-links.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qffdj27rs7xkxwlnhqapanpif0i5a337-android-tools-34.0.5.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "nix-shell",
    "outputs": {
      "out": {
        "path": "/nix/store/lbyfk2znsyls88d6fyylc3icffcf1jph-nix-shell"
      }
    },
    "system": "x86_64-linux"
  }
}
```
$ nix derivation show /nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv
```
{
  "/nix/store/8rymfdpd7g73d0xp47bk1lnwizgq9i8d-androidsdk.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontAutoPatchelf": "1",
      "dontPatchELF": "1",
      "dontStrip": "1",
      "installPhase": "cd $buildDir/extractedzip-0\n\n# Most Android Zip packages have a root folder, but some don't. We unpack\n# the zip file in a folder and we try to discover whether it has a single root\n# folder. If this is the case, we adjust the current working folder.\nif [ \"$(find . -mindepth 1 -maxdepth 1 -type d | wc -l)\" -eq 1 ]; then\n    cd \"$(find . -mindepth 1 -maxdepth 1 -type d)\"\nfi\nextractedZip=\"$PWD\"\n\npackageBaseDir=$out/libexec/android-sdk/cmdline-tools/13.0\nmkdir -p $packageBaseDir\ncd $packageBaseDir\ncp -a $extractedZip/* .\n# Auto patch all binaries\nautoPatchelf .\n\n\n# Strip double dots from the root path\nexport ANDROID_SDK_ROOT=\"$out/libexec/android-sdk\"\n\n# Wrap all scripts that require JAVA_HOME\nfind $ANDROID_SDK_ROOT/cmdline-tools/13.0/bin -maxdepth 1 -type f -executable | while read program; do\n  if grep -q \"JAVA_HOME\" $program; then\n    wrapProgram $program  --prefix PATH : /nix/store/n17ckjsgngxyyz6x900w589d92kpn116-openjdk-11.0.19+7/bin \\\n      --prefix ANDROID_SDK_ROOT : $ANDROID_SDK_ROOT\n  fi\ndone\n\n# Wrap sdkmanager script\nwrapProgram $ANDROID_SDK_ROOT/cmdline-tools/13.0/bin/sdkmanager \\\n  --prefix PATH : /nix/store/n17ckjsgngxyyz6x900w589d92kpn116-openjdk-11.0.19+7/bin \\\n  --add-flags \"--sdk_root=$ANDROID_SDK_ROOT\"\n\n# Patch all script shebangs\npatchShebangs $ANDROID_SDK_ROOT/cmdline-tools/13.0/bin\n\ncd $ANDROID_SDK_ROOT\n# Symlink all requested plugins\nln -s /nix/store/52wph07sa5m97mr94j3ld0wkxhpg9d18-android-sdk-platform-tools-33.0.3/libexec/android-sdk/platform-tools platform-tools\n\nln -s /nix/store/ibxk2dw2dc28xm2plfxff4f1ba1rr9f3-androidsdk-tools/libexec/android-sdk/tools tools\n\nln -s /nix/store/2wn3y9jjc095kq7ljyn2va7w3aghn5dh-android-sdk-patcher-1/libexec/android-sdk/patcher patcher\n\nmkdir -p build-tools\nln -s /nix/store/v4835zh4pnk676fsj8gv33nvdf977l9w-android-sdk-build-tools-34.0.0/libexec/android-sdk/build-tools/* build-tools\nln -s /nix/store/1xwh1ki3w1lyp9k9cj469qqcgjy02n91-android-sdk-build-tools-30.0.3/libexec/android-sdk/build-tools/* build-tools\n\n\n\nmkdir -p platforms\nln -s /nix/store/b4cywj41css1syqczx1kng6bwn8i1s98-android-sdk-platforms-34/libexec/android-sdk/platforms/* platforms\nln -s /nix/store/qpaql0vd5mi5y27a7sc4v7pxlq82cz9m-android-sdk-platforms-33/libexec/android-sdk/platforms/* platforms\nln -s /nix/store/20dpwz4c6b2dp7a2aczk8yxv2bvrpfp6-android-sdk-platforms-31/libexec/android-sdk/platforms/* platforms\nln -s /nix/store/fdb9j7z49cc7giwm751w5anx0g7hnyw9-android-sdk-platforms-30/libexec/android-sdk/platforms/* platforms\n\n\n\n\n\n\n\n\n\n\n# Link extras\n\n\n# Expose common executables in bin/\nmkdir -p $out/bin\n\nfor i in /nix/store/52wph07sa5m97mr94j3ld0wkxhpg9d18-android-sdk-platform-tools-33.0.3/bin/*; do\n    ln -s $i $out/bin\ndone\n\n\n\nfind $ANDROID_SDK_ROOT/cmdline-tools/13.0/bin -type f -executable | while read i; do\n    ln -s $i $out/bin\ndone\n\n# Write licenses\nmkdir -p licenses\nln -s /nix/store/v8gz7qvg3pf17nzxy73jgbamnk7dhkb5-androidenv-android-sdk-license licenses/android-sdk-license\nln -s /nix/store/8h0040mavff97hf14yzgym6qyq48wd16-androidenv-android-googletv-license licenses/android-googletv-license\nln -s /nix/store/jly2r3chqyxbakda9ic980rmxvf16582-androidenv-android-sdk-arm-dbt-license licenses/android-sdk-arm-dbt-license\nln -s /nix/store/5ni10s8rwbbh29g9l5di5f3rkcs7pgq1-androidenv-android-sdk-preview-license licenses/android-sdk-preview-license\nln -s /nix/store/m6sps2fr1y60r7l070n45nm9nfvpjzr8-androidenv-google-gdk-license licenses/google-gdk-license\nln -s /nix/store/pgq7kiipk5mjwcc4lwy48q34pdfqr8ih-androidenv-intel-android-extra-license licenses/intel-android-extra-license\nln -s /nix/store/60cw4g1br33i260lc9kbq351ngy28452-androidenv-intel-android-sysimage-license licenses/intel-android-sysimage-license\nln -s /nix/store/cxk8fpmadk42hvmrm4c3qxw993w3ks0b-androidenv-mips-android-sysimage-license licenses/mips-android-sysimage-license\n\n\n\n\nif [ ! -f $packageBaseDir/package.xml ]; then\n  cat << EOF > $packageBaseDir/package.xml\n<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n<ns2:repository\n  xmlns:ns2=\"http://schemas.android.com/repository/android/common/02\"\n  xmlns:ns3=\"http://schemas.android.com/repository/android/common/01\"\n  xmlns:ns4=\"http://schemas.android.com/repository/android/generic/01\"\n  xmlns:ns5=\"http://schemas.android.com/repository/android/generic/02\"\n  xmlns:ns6=\"http://schemas.android.com/sdk/android/repo/addon2/01\"\n  xmlns:ns7=\"http://schemas.android.com/sdk/android/repo/addon2/02\"\n  xmlns:ns8=\"http://schemas.android.com/sdk/android/repo/addon2/03\"\n  xmlns:ns9=\"http://schemas.android.com/sdk/android/repo/repository2/01\"\n  xmlns:ns10=\"http://schemas.android.com/sdk/android/repo/repository2/02\"\n  xmlns:ns11=\"http://schemas.android.com/sdk/android/repo/repository2/03\"\n  xmlns:ns12=\"http://schemas.android.com/sdk/android/repo/sys-img2/03\"\n  xmlns:ns13=\"http://schemas.android.com/sdk/android/repo/sys-img2/02\"\n  xmlns:ns14=\"http://schemas.android.com/sdk/android/repo/sys-img2/01\"\n  xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\">\n  <license id=\"android-sdk-license\" type=\"text\">Terms and Conditions\n\nThis is the Android Software Development Kit License Agreement\n\n1. Introduction\n\n1.1 The Android Software Development Kit (referred to in the License Agreement as the \"SDK\" and specifically including the Android system files, packaged APIs, and Google APIs add-ons) is licensed to you subject to the terms of the License Agreement. The License Agreement forms a legally binding contract between you and Google in relation to your use of the SDK.\n\n1.2 \"Android\" means the Android software stack for devices, as made available under the Android Open Source Project, which is located at the following URL: http://source.android.com/, as updated from time to time.\n\n1.3 A \"compatible implementation\" means any Android device that (i) complies with the Android Compatibility Definition document, which can be found at the Android compatibility website (http://source.android.com/compatibility) and which may be updated from time to time; and (ii) successfully passes the Android Compatibility Test Suite (CTS).\n\n1.4 \"Google\" means Google Inc., a Delaware corporation with principal place of business at 1600 Amphitheatre Parkway, Mountain View, CA 94043, United States.\n\n\n2. Accepting the License Agreement\n\n2.1 In order to use the SDK, you must first agree to the License Agreement. You may not use the SDK if you do not accept the License Agreement.\n\n2.2 By clicking to accept, you hereby agree to the terms of the License Agreement.\n\n2.3 You may not use the SDK and may not accept the License Agreement if you are a person barred from receiving the SDK under the laws of the United States or other countries, including the country in which you are resident or from which you use the SDK.\n\n2.4 If you are agreeing to be bound by the License Agreement on behalf of your employer or other entity, you represent and warrant that you have full legal authority to bind your employer or such entity to the License Agreement. If you do not have the requisite authority, you may not accept the License Agreement or use the SDK on behalf of your employer or other entity.\n\n\n3. SDK License from Google\n\n3.1 Subject to the terms of the License Agreement, Google grants you a limited, worldwide, royalty-free, non-assignable, non-exclusive, and non-sublicensable license to use the SDK solely to develop applications for compatible implementations of Android.\n\n3.2 You may not use this SDK to develop applications for other platforms (including non-compatible implementations of Android) or to develop another SDK. You are of course free to develop applications for other platforms, including non-compatible implementations of Android, provided that this SDK is not used for that purpose.\n\n3.3 You agree that Google or third parties own all legal right, title and interest in and to the SDK, including any Intellectual Property Rights that subsist in the SDK. \"Intellectual Property Rights\" means any and all rights under patent law, copyright law, trade secret law, trademark law, and any and all other proprietary rights. Google reserves all rights not expressly granted to you.\n\n3.4 You may not use the SDK for any purpose not expressly permitted by the License Agreement. Except to the extent required by applicable third party licenses, you may not copy (except for backup purposes), modify, adapt, redistribute, decompile, reverse engineer, disassemble, or create derivative works of the SDK or any part of the SDK.\n\n3.5 Use, reproduction and distribution of components of the SDK licensed under an open source software license are governed solely by the terms of that open source software license and not the License Agreement.\n\n3.6 You agree that the form and nature of the SDK that Google provides may change without prior notice to you and that future versions of the SDK may be incompatible with applications developed on previous versions of the SDK. You agree that Google may stop (permanently or temporarily) providing the SDK (or any features within the SDK) to you or to users generally at Google's sole discretion, without prior notice to you.\n\n3.7 Nothing in the License Agreement gives you a right to use any of Google's trade names, trademarks, service marks, logos, domain names, or other distinctive brand features.\n\n3.8 You agree that you will not remove, obscure, or alter any proprietary rights notices (including copyright and trademark notices) that may be affixed to or contained within the SDK.\n\n\n4. Use of the SDK by You\n\n4.1 Google agrees that it obtains no right, title or interest from you (or your licensors) under the License Agreement in or to any software applications that you develop using the SDK, including any intellectual property rights that subsist in those applications.\n\n4.2 You agree to use the SDK and write applications only for purposes that are permitted by (a) the License Agreement and (b) any applicable law, regulation or generally accepted practices or guidelines in the relevant jurisdictions (including any laws regarding the export of data or software to and from the United States or other relevant countries).\n\n4.3 You agree that if you use the SDK to develop applications for general public users, you will protect the privacy and legal rights of those users. If the users provide you with user names, passwords, or other login information or personal information, you must make the users aware that the information will be available to your application, and you must provide legally adequate privacy notice and protection for those users. If your application stores personal or sensitive information provided by users, it must do so securely. If the user provides your application with Google Account information, your application may only use that information to access the user's Google Account when, and for the limited purposes for which, the user has given you permission to do so.\n\n4.4 You agree that you will not engage in any activity with the SDK, including the development or distribution of an application, that interferes with, disrupts, damages, or accesses in an unauthorized manner the servers, networks, or other properties or services of any third party including, but not limited to, Google or any mobile communications carrier.\n\n4.5 You agree that you are solely responsible for (and that Google has no responsibility to you or to any third party for) any data, content, or resources that you create, transmit or display through Android and/or applications for Android, and for the consequences of your actions (including any loss or damage which Google may suffer) by doing so.\n\n4.6 You agree that you are solely responsible for (and that Google has no responsibility to you or to any third party for) any breach of your obligations under the License Agreement, any applicable third party contract or Terms of Service, or any applicable law or regulation, and for the consequences (including any loss or damage which Google or any third party may suffer) of any such breach.\n\n5. Your Developer Credentials\n\n5.1 You agree that you are responsible for maintaining the confidentiality of any developer credentials that may be issued to you by Google or which you may choose yourself and that you will be solely responsible for all applications that are developed under your developer credentials.\n\n6. Privacy and Information\n\n6.1 In order to continually innovate and improve the SDK, Google may collect certain usage statistics from the software including but not limited to a unique identifier, associated IP address, version number of the software, and information on which tools and/or services in the SDK are being used and how they are being used. Before any of this information is collected, the SDK will notify you and seek your consent. If you withhold consent, the information will not be collected.\n\n6.2 The data collected is examined in the aggregate to improve the SDK and is maintained in accordance with Google's Privacy Policy.\n\n\n7. Third Party Applications\n\n7.1 If you use the SDK to run applications developed by a third party or that access data, content or resources provided by a third party, you agree that Google is not responsible for those applications, data, content, or resources. You understand that all data, content or resources which you may access through such third party applications are the sole responsibility of the person from which they originated and that Google is not liable for any loss or damage that you may experience as a result of the use or access of any of those third party applications, data, content, or resources.\n\n7.2 You should be aware the data, content, and resources presented to you through such a third party application may be protected by intellectual property rights which are owned by the providers (or by other persons or companies on their behalf). You may not modify, rent, lease, loan, sell, distribute or create derivative works based on these data, content, or resources (either in whole or in part) unless you have been specifically given permission to do so by the relevant owners.\n\n7.3 You acknowledge that your use of such third party applications, data, content, or resources may be subject to separate terms between you and the relevant third party. In that case, the License Agreement does not affect your legal relationship with these third parties.\n\n\n8. Using Android APIs\n\n8.1 Google Data APIs\n\n8.1.1 If you use any API to retrieve data from Google, you acknowledge that the data may be protected by intellectual property rights which are owned by Google or those parties that provide the data (or by other persons or companies on their behalf). Your use of any such API may be subject to additional Terms of Service. You may not modify, rent, lease, loan, sell, distribute or create derivative works based on this data (either in whole or in part) unless allowed by the relevant Terms of Service.\n\n8.1.2 If you use any API to retrieve a user's data from Google, you acknowledge and agree that you shall retrieve data only with the user's explicit consent and only when, and for the limited purposes for which, the user has given you permission to do so. If you use the Android Recognition Service API, documented at the following URL: https://developer.android.com/reference/android/speech/RecognitionService, as updated from time to time, you acknowledge that the use of the API is subject to the Data Processing Addendum for Products where Google is a Data Processor, which is located at the following URL: https://privacy.google.com/businesses/gdprprocessorterms/, as updated from time to time. By clicking to accept, you hereby agree to the terms of the Data Processing Addendum for Products where Google is a Data Processor.\n\n\n9. Terminating the License Agreement\n\n9.1 The License Agreement will continue to apply until terminated by either you or Google as set out below.\n\n9.2 If you want to terminate the License Agreement, you may do so by ceasing your use of the SDK and any relevant developer credentials.\n\n9.3 Google may at any time, terminate the License Agreement with you if: (A) you have breached any provision of the License Agreement; or (B) Google is required to do so by law; or (C) the partner with whom Google offered certain parts of SDK (such as APIs) to you has terminated its relationship with Google or ceased to offer certain parts of the SDK to you; or (D) Google decides to no longer provide the SDK or certain parts of the SDK to users in the country in which you are resident or from which you use the service, or the provision of the SDK or certain SDK services to you by Google is, in Google's sole discretion, no longer commercially viable.\n\n9.4 When the License Agreement comes to an end, all of the legal rights, obligations and liabilities that you and Google have benefited from, been subject to (or which have accrued over time whilst the License Agreement has been in force) or which are expressed to continue indefinitely, shall be unaffected by this cessation, and the provisions of paragraph 14.7 shall continue to apply to such rights, obligations and liabilities indefinitely.\n\n\n10. DISCLAIMER OF WARRANTIES\n\n10.1 YOU EXPRESSLY UNDERSTAND AND AGREE THAT YOUR USE OF THE SDK IS AT YOUR SOLE RISK AND THAT THE SDK IS PROVIDED \"AS IS\" AND \"AS AVAILABLE\" WITHOUT WARRANTY OF ANY KIND FROM GOOGLE.\n\n10.2 YOUR USE OF THE SDK AND ANY MATERIAL DOWNLOADED OR OTHERWISE OBTAINED THROUGH THE USE OF THE SDK IS AT YOUR OWN DISCRETION AND RISK AND YOU ARE SOLELY RESPONSIBLE FOR ANY DAMAGE TO YOUR COMPUTER SYSTEM OR OTHER DEVICE OR LOSS OF DATA THAT RESULTS FROM SUCH USE.\n\n10.3 GOOGLE FURTHER EXPRESSLY DISCLAIMS ALL WARRANTIES AND CONDITIONS OF ANY KIND, WHETHER EXPRESS OR IMPLIED, INCLUDING, BUT NOT LIMITED TO THE IMPLIED WARRANTIES AND CONDITIONS OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT.\n\n\n11. LIMITATION OF LIABILITY\n\n11.1 YOU EXPRESSLY UNDERSTAND AND AGREE THAT GOOGLE, ITS SUBSIDIARIES AND AFFILIATES, AND ITS LICENSORS SHALL NOT BE LIABLE TO YOU UNDER ANY THEORY OF LIABILITY FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL OR EXEMPLARY DAMAGES THAT MAY BE INCURRED BY YOU, INCLUDING ANY LOSS OF DATA, WHETHER OR NOT GOOGLE OR ITS REPRESENTATIVES HAVE BEEN ADVISED OF OR SHOULD HAVE BEEN AWARE OF THE POSSIBILITY OF ANY SUCH LOSSES ARISING.\n\n\n12. Indemnification\n\n12.1 To the maximum extent permitted by law, you agree to defend, indemnify and hold harmless Google, its affiliates and their respective directors, officers, employees and agents from and against any and all claims, actions, suits or proceedings, as well as any and all losses, liabilities, damages, costs and expenses (including reasonable attorneys fees) arising out of or accruing from (a) your use of the SDK, (b) any application you develop on the SDK that infringes any copyright, trademark, trade secret, trade dress, patent or other intellectual property right of any person or defames any person or violates their rights of publicity or privacy, and (c) any non-compliance by you with the License Agreement.\n\n\n13. Changes to the License Agreement\n\n13.1 Google may make changes to the License Agreement as it distributes new versions of the SDK. When these changes are made, Google will make a new version of the License Agreement available on the website where the SDK is made available.\n\n\n14. General Legal Terms\n\n14.1 The License Agreement constitutes the whole legal agreement between you and Google and governs your use of the SDK (excluding any services which Google may provide to you under a separate written agreement), and completely replaces any prior agreements between you and Google in relation to the SDK.\n\n14.2 You agree that if Google does not exercise or enforce any legal right or remedy which is contained in the License Agreement (or which Google has the benefit of under any applicable law), this will not be taken to be a formal waiver of Google's rights and that those rights or remedies will still be available to Google.\n\n14.3 If any court of law, having the jurisdiction to decide on this matter, rules that any provision of the License Agreement is invalid, then that provision will be removed from the License Agreement without affecting the rest of the License Agreement. The remaining provisions of the License Agreement will continue to be valid and enforceable.\n\n14.4 You acknowledge and agree that each member of the group of companies of which Google is the parent shall be third party beneficiaries to the License Agreement and that such other companies shall be entitled to directly enforce, and rely upon, any provision of the License Agreement that confers a benefit on (or rights in favor of) them. Other than this, no other person or company shall be third party beneficiaries to the License Agreement.\n\n14.5 EXPORT RESTRICTIONS. THE SDK IS SUBJECT TO UNITED STATES EXPORT LAWS AND REGULATIONS. YOU MUST COMPLY WITH ALL DOMESTIC AND INTERNATIONAL EXPORT LAWS AND REGULATIONS THAT APPLY TO THE SDK. THESE LAWS INCLUDE RESTRICTIONS ON DESTINATIONS, END USERS AND END USE.\n\n14.6 The rights granted in the License Agreement may not be assigned or transferred by either you or Google without the prior written approval of the other party. Neither you nor Google shall be permitted to delegate their responsibilities or obligations under the License Agreement without the prior written approval of the other party.\n\n14.7 The License Agreement, and your relationship with Google under the License Agreement, shall be governed by the laws of the State of California without regard to its conflict of laws provisions. You and Google agree to submit to the exclusive jurisdiction of the courts located within the county of Santa Clara, California to resolve any legal matter arising from the License Agreement. Notwithstanding this, you agree that Google shall still be allowed to apply for injunctive remedies (or an equivalent type of urgent legal relief) in any jurisdiction.\n\n\nJanuary 16, 2019</license>\n  <localPackage path=\"cmdline-tools;13.0\" obsolete=\"false\">\n    <type-details xsi:type=\"ns5:genericDetailsType\"/>\n    <revision><major>13</major><minor>0</minor></revision>\n    \n    <display-name>Android SDK Command-line Tools</display-name>\n    <uses-license ref=\"android-sdk-license\"/>\n  </localPackage>\n</ns2:repository>\n\nEOF\nfi\n",
      "mesonFlags": "",
      "name": "androidsdk",
      "nativeBuildInputs": "/nix/store/awd6bmx4i7z2izj8ri5qjddpbw65lnnq-unzip-6.0 /nix/store/f1nc2pafznzcdzcnmzz245x70knmxxf4-make-shell-wrapper-hook /nix/store/028x6ll5wksyfkny3zzpyxzqm5za0aak-auto-patchelf-hook",
      "out": "/nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk",
      "outputs": "out",
      "patches": "",
      "pname": "android-sdk-cmdline-tools",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "src": "/nix/store/ay0rmdg3zilgv480pz3dxb34wgj9qqrr-commandlinetools-linux-11479570_latest.zip",
      "stdenv": "/nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "unpackPhase": "buildDir=$PWD\ni=0\nfor srcArchive in $src; do\n  extractedZip=\"extractedzip-$i\"\n  i=$((i+1))\n  cd \"$buildDir\"\n  mkdir \"$extractedZip\"\n  cd \"$extractedZip\"\n  unpackFile \"$srcArchive\"\ndone\n",
      "version": "13.0"
    },
    "inputDrvs": {
      "/nix/store/3pdr4hzaddf47b12g41wzwn4s7p74aml-androidsdk-tools.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/54iki17xsba7p647f5h56pcxxgrc717m-android-sdk-platforms-31.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/5hhjpf7ggj6026ngp7m7mg4wlzpc8kv9-make-shell-wrapper-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/5zzf0vjlb3szc18r2w0wqn7qb53m18qi-android-sdk-build-tools-34.0.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/96j7mvs5427kbfbg02zbf3586gnsr7b6-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/a4r0b2gxc7ni1zmzmbbkafh2b4v51ski-android-sdk-platforms-30.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/byzmvwf2bfyayvgkq6y3la9g9k6ak1kp-androidenv-android-sdk-arm-dbt-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/fn215hqsi1pby3fq2fw6gb891gng76hn-android-sdk-platform-tools-33.0.3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/gjib35s244mxhlshyd08582sb3xasygc-android-sdk-platforms-33.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/i5g6pyg8dvpn0jqa1jnsypdiwism1ila-androidenv-android-sdk-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/i5k8lakzxbymwhcqi3flapw7apnzk6y6-android-sdk-platforms-34.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/jnm2249gyarbs1nir7mzam257fgamrpf-bash-5.2p26.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/kv2cwipp9887jgi2l4q86r8b0f5rx44s-androidenv-intel-android-extra-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/ld57nw3jzmy4baclj5g4v4dcyjsgrpcf-unzip-6.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/n42q7dmciqz5g4yx28jwdbncyz6yi255-androidenv-android-sdk-preview-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/n9c6gml51ifis8jhwzqd24sddr7ky62s-openjdk-11.0.19+7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/nns7kblckdwzfp2z6via51nw3ql19c6v-androidenv-google-gdk-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qa347c7bpkxhrv9h816zm4svzhr06lgl-androidenv-intel-android-sysimage-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qhlwi4nwx55vgvyckpk54zcsda8q1mb6-auto-patchelf-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qqca3jsrlwmn0m5gms4c3qjf6ppm1pm3-android-sdk-patcher-1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qrd6li8iz2kyph53zi8syfr7dvd7qp39-androidenv-android-googletv-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/vnb5m30fnmh9jfwy9xy0mmqkvzvxs338-commandlinetools-linux-11479570_latest.zip.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/wp4am45iqb3vq7k5jd6j30qv21kbzm55-androidenv-mips-android-sysimage-license.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "androidsdk",
    "outputs": {
      "out": {
        "path": "/nix/store/bswwayzhdx10av9ixqy12d75chvfpyj6-androidsdk"
      }
    },
    "system": "x86_64-linux"
  }
}
```
$ nix derivation show /nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv
```
{
  "/nix/store/9sr2ch7n8ljs8zcyxzgl1g8s1gy78wdb-android-sdk-build-tools-30.0.3.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildInputs": "/nix/store/ij144ma6vs8acil8r9hgr8xkb1dp9azg-glibc-2.39-5-dev /nix/store/vi5lphqwg9cj7xkaggvw5n0wqsmwdlq5-zlib-1.3.1-dev /nix/store/armav2i4wqnvc6f8s6zfgrli89y8qxcx-ncurses-abi5-compat-6.4-dev /nix/store/0gsbcfvyykpgh6bp59abzn2rhkr5p4wk-glibc-2.39-5-dev /nix/store/2bj002h1655n8anaswviijdbijk94jzr-zlib-1.3.1-dev /nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev /nix/store/0hfl2ldkfn0frv1q0glayzkg7ndjbhzn-libcxx-17.0.6-dev",
      "builder": "/nix/store/dy2z01kpnxn7dn2kgfdxs4fm8xy9mb89-bash-5.2p26/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontAutoPatchelf": "1",
      "dontPatchELF": "1",
      "dontStrip": "1",
      "installPhase": "cd $buildDir/extractedzip-0\n\n# Most Android Zip packages have a root folder, but some don't. We unpack\n# the zip file in a folder and we try to discover whether it has a single root\n# folder. If this is the case, we adjust the current working folder.\nif [ \"$(find . -mindepth 1 -maxdepth 1 -type d | wc -l)\" -eq 1 ]; then\n    cd \"$(find . -mindepth 1 -maxdepth 1 -type d)\"\nfi\nextractedZip=\"$PWD\"\n\npackageBaseDir=$out/libexec/android-sdk/build-tools/30.0.3\nmkdir -p $packageBaseDir\ncd $packageBaseDir\ncp -a $extractedZip/* .\naddAutoPatchelfSearchPath $packageBaseDir/lib\nif [[ -d $packageBaseDir/lib64 ]]; then\n  addAutoPatchelfSearchPath $packageBaseDir/lib64\n  autoPatchelf --no-recurse $packageBaseDir/lib64\nfi\nautoPatchelf --no-recurse $packageBaseDir\n\n\nwrapProgram $PWD/mainDexClasses \\\n  --prefix PATH : /nix/store/mrspaijbsp1gi69l45ifnqaa3wigjl6d-openjdk-8u362-ga/bin\n\n\ncd $out/libexec/android-sdk\nln -s /nix/store/ibxk2dw2dc28xm2plfxff4f1ba1rr9f3-androidsdk-tools/libexec/android-sdk/tools tools\n\n\n\nif [ ! -f $packageBaseDir/package.xml ]; then\n  cat << EOF > $packageBaseDir/package.xml\n<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n<ns2:repository\n  xmlns:ns2=\"http://schemas.android.com/repository/android/common/02\"\n  xmlns:ns3=\"http://schemas.android.com/repository/android/common/01\"\n  xmlns:ns4=\"http://schemas.android.com/repository/android/generic/01\"\n  xmlns:ns5=\"http://schemas.android.com/repository/android/generic/02\"\n  xmlns:ns6=\"http://schemas.android.com/sdk/android/repo/addon2/01\"\n  xmlns:ns7=\"http://schemas.android.com/sdk/android/repo/addon2/02\"\n  xmlns:ns8=\"http://schemas.android.com/sdk/android/repo/addon2/03\"\n  xmlns:ns9=\"http://schemas.android.com/sdk/android/repo/repository2/01\"\n  xmlns:ns10=\"http://schemas.android.com/sdk/android/repo/repository2/02\"\n  xmlns:ns11=\"http://schemas.android.com/sdk/android/repo/repository2/03\"\n  xmlns:ns12=\"http://schemas.android.com/sdk/android/repo/sys-img2/03\"\n  xmlns:ns13=\"http://schemas.android.com/sdk/android/repo/sys-img2/02\"\n  xmlns:ns14=\"http://schemas.android.com/sdk/android/repo/sys-img2/01\"\n  xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\">\n  <license id=\"android-sdk-license\" type=\"text\">Terms and Conditions\n\nThis is the Android Software Development Kit License Agreement\n\n1. Introduction\n\n1.1 The Android Software Development Kit (referred to in the License Agreement as the \"SDK\" and specifically including the Android system files, packaged APIs, and Google APIs add-ons) is licensed to you subject to the terms of the License Agreement. The License Agreement forms a legally binding contract between you and Google in relation to your use of the SDK.\n\n1.2 \"Android\" means the Android software stack for devices, as made available under the Android Open Source Project, which is located at the following URL: http://source.android.com/, as updated from time to time.\n\n1.3 A \"compatible implementation\" means any Android device that (i) complies with the Android Compatibility Definition document, which can be found at the Android compatibility website (http://source.android.com/compatibility) and which may be updated from time to time; and (ii) successfully passes the Android Compatibility Test Suite (CTS).\n\n1.4 \"Google\" means Google Inc., a Delaware corporation with principal place of business at 1600 Amphitheatre Parkway, Mountain View, CA 94043, United States.\n\n\n2. Accepting the License Agreement\n\n2.1 In order to use the SDK, you must first agree to the License Agreement. You may not use the SDK if you do not accept the License Agreement.\n\n2.2 By clicking to accept, you hereby agree to the terms of the License Agreement.\n\n2.3 You may not use the SDK and may not accept the License Agreement if you are a person barred from receiving the SDK under the laws of the United States or other countries, including the country in which you are resident or from which you use the SDK.\n\n2.4 If you are agreeing to be bound by the License Agreement on behalf of your employer or other entity, you represent and warrant that you have full legal authority to bind your employer or such entity to the License Agreement. If you do not have the requisite authority, you may not accept the License Agreement or use the SDK on behalf of your employer or other entity.\n\n\n3. SDK License from Google\n\n3.1 Subject to the terms of the License Agreement, Google grants you a limited, worldwide, royalty-free, non-assignable, non-exclusive, and non-sublicensable license to use the SDK solely to develop applications for compatible implementations of Android.\n\n3.2 You may not use this SDK to develop applications for other platforms (including non-compatible implementations of Android) or to develop another SDK. You are of course free to develop applications for other platforms, including non-compatible implementations of Android, provided that this SDK is not used for that purpose.\n\n3.3 You agree that Google or third parties own all legal right, title and interest in and to the SDK, including any Intellectual Property Rights that subsist in the SDK. \"Intellectual Property Rights\" means any and all rights under patent law, copyright law, trade secret law, trademark law, and any and all other proprietary rights. Google reserves all rights not expressly granted to you.\n\n3.4 You may not use the SDK for any purpose not expressly permitted by the License Agreement. Except to the extent required by applicable third party licenses, you may not copy (except for backup purposes), modify, adapt, redistribute, decompile, reverse engineer, disassemble, or create derivative works of the SDK or any part of the SDK.\n\n3.5 Use, reproduction and distribution of components of the SDK licensed under an open source software license are governed solely by the terms of that open source software license and not the License Agreement.\n\n3.6 You agree that the form and nature of the SDK that Google provides may change without prior notice to you and that future versions of the SDK may be incompatible with applications developed on previous versions of the SDK. You agree that Google may stop (permanently or temporarily) providing the SDK (or any features within the SDK) to you or to users generally at Google's sole discretion, without prior notice to you.\n\n3.7 Nothing in the License Agreement gives you a right to use any of Google's trade names, trademarks, service marks, logos, domain names, or other distinctive brand features.\n\n3.8 You agree that you will not remove, obscure, or alter any proprietary rights notices (including copyright and trademark notices) that may be affixed to or contained within the SDK.\n\n\n4. Use of the SDK by You\n\n4.1 Google agrees that it obtains no right, title or interest from you (or your licensors) under the License Agreement in or to any software applications that you develop using the SDK, including any intellectual property rights that subsist in those applications.\n\n4.2 You agree to use the SDK and write applications only for purposes that are permitted by (a) the License Agreement and (b) any applicable law, regulation or generally accepted practices or guidelines in the relevant jurisdictions (including any laws regarding the export of data or software to and from the United States or other relevant countries).\n\n4.3 You agree that if you use the SDK to develop applications for general public users, you will protect the privacy and legal rights of those users. If the users provide you with user names, passwords, or other login information or personal information, you must make the users aware that the information will be available to your application, and you must provide legally adequate privacy notice and protection for those users. If your application stores personal or sensitive information provided by users, it must do so securely. If the user provides your application with Google Account information, your application may only use that information to access the user's Google Account when, and for the limited purposes for which, the user has given you permission to do so.\n\n4.4 You agree that you will not engage in any activity with the SDK, including the development or distribution of an application, that interferes with, disrupts, damages, or accesses in an unauthorized manner the servers, networks, or other properties or services of any third party including, but not limited to, Google or any mobile communications carrier.\n\n4.5 You agree that you are solely responsible for (and that Google has no responsibility to you or to any third party for) any data, content, or resources that you create, transmit or display through Android and/or applications for Android, and for the consequences of your actions (including any loss or damage which Google may suffer) by doing so.\n\n4.6 You agree that you are solely responsible for (and that Google has no responsibility to you or to any third party for) any breach of your obligations under the License Agreement, any applicable third party contract or Terms of Service, or any applicable law or regulation, and for the consequences (including any loss or damage which Google or any third party may suffer) of any such breach.\n\n5. Your Developer Credentials\n\n5.1 You agree that you are responsible for maintaining the confidentiality of any developer credentials that may be issued to you by Google or which you may choose yourself and that you will be solely responsible for all applications that are developed under your developer credentials.\n\n6. Privacy and Information\n\n6.1 In order to continually innovate and improve the SDK, Google may collect certain usage statistics from the software including but not limited to a unique identifier, associated IP address, version number of the software, and information on which tools and/or services in the SDK are being used and how they are being used. Before any of this information is collected, the SDK will notify you and seek your consent. If you withhold consent, the information will not be collected.\n\n6.2 The data collected is examined in the aggregate to improve the SDK and is maintained in accordance with Google's Privacy Policy.\n\n\n7. Third Party Applications\n\n7.1 If you use the SDK to run applications developed by a third party or that access data, content or resources provided by a third party, you agree that Google is not responsible for those applications, data, content, or resources. You understand that all data, content or resources which you may access through such third party applications are the sole responsibility of the person from which they originated and that Google is not liable for any loss or damage that you may experience as a result of the use or access of any of those third party applications, data, content, or resources.\n\n7.2 You should be aware the data, content, and resources presented to you through such a third party application may be protected by intellectual property rights which are owned by the providers (or by other persons or companies on their behalf). You may not modify, rent, lease, loan, sell, distribute or create derivative works based on these data, content, or resources (either in whole or in part) unless you have been specifically given permission to do so by the relevant owners.\n\n7.3 You acknowledge that your use of such third party applications, data, content, or resources may be subject to separate terms between you and the relevant third party. In that case, the License Agreement does not affect your legal relationship with these third parties.\n\n\n8. Using Android APIs\n\n8.1 Google Data APIs\n\n8.1.1 If you use any API to retrieve data from Google, you acknowledge that the data may be protected by intellectual property rights which are owned by Google or those parties that provide the data (or by other persons or companies on their behalf). Your use of any such API may be subject to additional Terms of Service. You may not modify, rent, lease, loan, sell, distribute or create derivative works based on this data (either in whole or in part) unless allowed by the relevant Terms of Service.\n\n8.1.2 If you use any API to retrieve a user's data from Google, you acknowledge and agree that you shall retrieve data only with the user's explicit consent and only when, and for the limited purposes for which, the user has given you permission to do so. If you use the Android Recognition Service API, documented at the following URL: https://developer.android.com/reference/android/speech/RecognitionService, as updated from time to time, you acknowledge that the use of the API is subject to the Data Processing Addendum for Products where Google is a Data Processor, which is located at the following URL: https://privacy.google.com/businesses/gdprprocessorterms/, as updated from time to time. By clicking to accept, you hereby agree to the terms of the Data Processing Addendum for Products where Google is a Data Processor.\n\n\n9. Terminating the License Agreement\n\n9.1 The License Agreement will continue to apply until terminated by either you or Google as set out below.\n\n9.2 If you want to terminate the License Agreement, you may do so by ceasing your use of the SDK and any relevant developer credentials.\n\n9.3 Google may at any time, terminate the License Agreement with you if: (A) you have breached any provision of the License Agreement; or (B) Google is required to do so by law; or (C) the partner with whom Google offered certain parts of SDK (such as APIs) to you has terminated its relationship with Google or ceased to offer certain parts of the SDK to you; or (D) Google decides to no longer provide the SDK or certain parts of the SDK to users in the country in which you are resident or from which you use the service, or the provision of the SDK or certain SDK services to you by Google is, in Google's sole discretion, no longer commercially viable.\n\n9.4 When the License Agreement comes to an end, all of the legal rights, obligations and liabilities that you and Google have benefited from, been subject to (or which have accrued over time whilst the License Agreement has been in force) or which are expressed to continue indefinitely, shall be unaffected by this cessation, and the provisions of paragraph 14.7 shall continue to apply to such rights, obligations and liabilities indefinitely.\n\n\n10. DISCLAIMER OF WARRANTIES\n\n10.1 YOU EXPRESSLY UNDERSTAND AND AGREE THAT YOUR USE OF THE SDK IS AT YOUR SOLE RISK AND THAT THE SDK IS PROVIDED \"AS IS\" AND \"AS AVAILABLE\" WITHOUT WARRANTY OF ANY KIND FROM GOOGLE.\n\n10.2 YOUR USE OF THE SDK AND ANY MATERIAL DOWNLOADED OR OTHERWISE OBTAINED THROUGH THE USE OF THE SDK IS AT YOUR OWN DISCRETION AND RISK AND YOU ARE SOLELY RESPONSIBLE FOR ANY DAMAGE TO YOUR COMPUTER SYSTEM OR OTHER DEVICE OR LOSS OF DATA THAT RESULTS FROM SUCH USE.\n\n10.3 GOOGLE FURTHER EXPRESSLY DISCLAIMS ALL WARRANTIES AND CONDITIONS OF ANY KIND, WHETHER EXPRESS OR IMPLIED, INCLUDING, BUT NOT LIMITED TO THE IMPLIED WARRANTIES AND CONDITIONS OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT.\n\n\n11. LIMITATION OF LIABILITY\n\n11.1 YOU EXPRESSLY UNDERSTAND AND AGREE THAT GOOGLE, ITS SUBSIDIARIES AND AFFILIATES, AND ITS LICENSORS SHALL NOT BE LIABLE TO YOU UNDER ANY THEORY OF LIABILITY FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL OR EXEMPLARY DAMAGES THAT MAY BE INCURRED BY YOU, INCLUDING ANY LOSS OF DATA, WHETHER OR NOT GOOGLE OR ITS REPRESENTATIVES HAVE BEEN ADVISED OF OR SHOULD HAVE BEEN AWARE OF THE POSSIBILITY OF ANY SUCH LOSSES ARISING.\n\n\n12. Indemnification\n\n12.1 To the maximum extent permitted by law, you agree to defend, indemnify and hold harmless Google, its affiliates and their respective directors, officers, employees and agents from and against any and all claims, actions, suits or proceedings, as well as any and all losses, liabilities, damages, costs and expenses (including reasonable attorneys fees) arising out of or accruing from (a) your use of the SDK, (b) any application you develop on the SDK that infringes any copyright, trademark, trade secret, trade dress, patent or other intellectual property right of any person or defames any person or violates their rights of publicity or privacy, and (c) any non-compliance by you with the License Agreement.\n\n\n13. Changes to the License Agreement\n\n13.1 Google may make changes to the License Agreement as it distributes new versions of the SDK. When these changes are made, Google will make a new version of the License Agreement available on the website where the SDK is made available.\n\n\n14. General Legal Terms\n\n14.1 The License Agreement constitutes the whole legal agreement between you and Google and governs your use of the SDK (excluding any services which Google may provide to you under a separate written agreement), and completely replaces any prior agreements between you and Google in relation to the SDK.\n\n14.2 You agree that if Google does not exercise or enforce any legal right or remedy which is contained in the License Agreement (or which Google has the benefit of under any applicable law), this will not be taken to be a formal waiver of Google's rights and that those rights or remedies will still be available to Google.\n\n14.3 If any court of law, having the jurisdiction to decide on this matter, rules that any provision of the License Agreement is invalid, then that provision will be removed from the License Agreement without affecting the rest of the License Agreement. The remaining provisions of the License Agreement will continue to be valid and enforceable.\n\n14.4 You acknowledge and agree that each member of the group of companies of which Google is the parent shall be third party beneficiaries to the License Agreement and that such other companies shall be entitled to directly enforce, and rely upon, any provision of the License Agreement that confers a benefit on (or rights in favor of) them. Other than this, no other person or company shall be third party beneficiaries to the License Agreement.\n\n14.5 EXPORT RESTRICTIONS. THE SDK IS SUBJECT TO UNITED STATES EXPORT LAWS AND REGULATIONS. YOU MUST COMPLY WITH ALL DOMESTIC AND INTERNATIONAL EXPORT LAWS AND REGULATIONS THAT APPLY TO THE SDK. THESE LAWS INCLUDE RESTRICTIONS ON DESTINATIONS, END USERS AND END USE.\n\n14.6 The rights granted in the License Agreement may not be assigned or transferred by either you or Google without the prior written approval of the other party. Neither you nor Google shall be permitted to delegate their responsibilities or obligations under the License Agreement without the prior written approval of the other party.\n\n14.7 The License Agreement, and your relationship with Google under the License Agreement, shall be governed by the laws of the State of California without regard to its conflict of laws provisions. You and Google agree to submit to the exclusive jurisdiction of the courts located within the county of Santa Clara, California to resolve any legal matter arising from the License Agreement. Notwithstanding this, you agree that Google shall still be allowed to apply for injunctive remedies (or an equivalent type of urgent legal relief) in any jurisdiction.\n\n\nJanuary 16, 2019</license>\n  <localPackage path=\"build-tools;30.0.3\" obsolete=\"false\">\n    <type-details xsi:type=\"ns5:genericDetailsType\"/>\n    <revision><major>30</major><micro>3</micro><minor>0</minor></revision>\n    <dependencies><dependency path=\"tools\"/></dependencies>\n    <display-name>Android SDK Build-Tools 30.0.3</display-name>\n    <uses-license ref=\"android-sdk-license\"/>\n  </localPackage>\n</ns2:repository>\n\nEOF\nfi\n",
      "mesonFlags": "",
      "name": "android-sdk-build-tools-30.0.3",
      "nativeBuildInputs": "/nix/store/awd6bmx4i7z2izj8ri5qjddpbw65lnnq-unzip-6.0 /nix/store/f1nc2pafznzcdzcnmzz245x70knmxxf4-make-shell-wrapper-hook /nix/store/028x6ll5wksyfkny3zzpyxzqm5za0aak-auto-patchelf-hook",
      "noAuditTmpdir": "1",
      "out": "/nix/store/1xwh1ki3w1lyp9k9cj469qqcgjy02n91-android-sdk-build-tools-30.0.3",
      "outputs": "out",
      "patches": "",
      "pname": "android-sdk-build-tools",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "src": "/nix/store/h6a29w8hnmgwk3vyz2b33w8f470lfn10-build-tools_r30.0.3-linux.zip",
      "stdenv": "/nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "unpackPhase": "buildDir=$PWD\ni=0\nfor srcArchive in $src; do\n  extractedZip=\"extractedzip-$i\"\n  i=$((i+1))\n  cd \"$buildDir\"\n  mkdir \"$extractedZip\"\n  cd \"$extractedZip\"\n  unpackFile \"$srcArchive\"\ndone\n",
      "version": "30.0.3"
    },
    "inputDrvs": {
      "/nix/store/3pdr4hzaddf47b12g41wzwn4s7p74aml-androidsdk-tools.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/4hd0y3gb98r7axq15hdhgc8853fvkq9k-build-tools_r30.0.3-linux.zip.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/5hhjpf7ggj6026ngp7m7mg4wlzpc8kv9-make-shell-wrapper-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/6w7ifx531c921i2jjsavir7snisp1hvs-glibc-2.39-5.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/96j7mvs5427kbfbg02zbf3586gnsr7b6-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/banilw9vy55f4wyxhahac4vbbcpnkx85-libcxx-17.0.6.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/cnfga0cbkmf5fl2pz78svl9i5jqiknfx-zlib-1.3.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/fig01ylm8j5ii826ygkwm8rpx7kcj0zc-zlib-1.3.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/jnm2249gyarbs1nir7mzam257fgamrpf-bash-5.2p26.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/k7r14x03888sny954645yvwvan24fng9-ncurses-abi5-compat-6.4.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/ld57nw3jzmy4baclj5g4v4dcyjsgrpcf-unzip-6.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qhlwi4nwx55vgvyckpk54zcsda8q1mb6-auto-patchelf-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/y4c0bhsgclw9a5pfn76ff3cfjdp07sf7-openjdk-8u362-ga.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/zknc8k5hhnd3mblkvx65mada6hip25zx-glibc-2.39-5.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "android-sdk-build-tools-30.0.3",
    "outputs": {
      "out": {
        "path": "/nix/store/1xwh1ki3w1lyp9k9cj469qqcgjy02n91-android-sdk-build-tools-30.0.3"
      }
    },
    "system": "x86_64-linux"
  }
}

```
$ nix derivation show /nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv
```
{
  "/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/7baqxbhgqdnsjsgjzzxanh3j5mqwwymb-bash-5.2p26/bin/bash",
    "env": {
      "CFLAGS": "",
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/7baqxbhgqdnsjsgjzzxanh3j5mqwwymb-bash-5.2p26/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "--with-shared --without-debug --enable-pc-files --enable-symlinks --with-manpage-format=normal --disable-stripping --with-versioned-syms --enable-widec --with-abi-version=5",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "dev": "/nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev",
      "doCheck": "",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "man": "/nix/store/qi0wmbnml34p4lbpcx8hn5dy4px8p1fm-ncurses-abi5-compat-6.4-man",
      "mesonFlags": "",
      "name": "ncurses-abi5-compat-6.4",
      "nativeBuildInputs": "/nix/store/i1py02zq2glv721j5y4jm68s3vkwaica-pkg-config-wrapper-0.29.2",
      "out": "/nix/store/3hslqdwi1f2dh9ql8b2757kkqjzfqjrv-ncurses-abi5-compat-6.4",
      "outputs": "out dev man",
      "patches": "",
      "pname": "ncurses-abi5-compat",
      "postFixup": "# Determine what suffixes our libraries have\nsuffix=\"$(awk -F': ' 'f{print $3; f=0} /default library suffix/{f=1}' config.log)\"\nlibs=\"$(ls $dev/lib/pkgconfig | tr ' ' '\\n' | sed \"s,\\(.*\\)$suffix\\.pc,\\1,g\")\"\nsuffixes=\"$(echo \"$suffix\" | awk '{for (i=1; i < length($0); i++) {x=substr($0, i+1, length($0)-i); print x}}')\"\n\n# Get the path to the config util\ncfg=$(basename $dev/bin/ncurses*-config)\n\n# symlink the full suffixed include directory\nln -svf . $dev/include/ncurses$suffix\n\nfor newsuffix in $suffixes \"\"; do\n  # Create a non-abi versioned config util links\n  ln -svf $cfg $dev/bin/ncurses$newsuffix-config\n\n  # Allow for end users who #include <ncurses?w/*.h>\n  ln -svf . $dev/include/ncurses$newsuffix\n\n  for library in $libs; do\n    for dylibtype in so dll dylib; do\n      if [ -e \"$out/lib/lib${library}$suffix.$dylibtype\" ]; then\n        ln -svf lib${library}$suffix.$dylibtype $out/lib/lib$library$newsuffix.$dylibtype\n        ln -svf lib${library}$suffix.$dylibtype.5 $out/lib/lib$library$newsuffix.$dylibtype.5\n        if [ \"ncurses\" = \"$library\" ]\n        then\n          # make libtinfo symlinks\n          ln -svf lib${library}$suffix.$dylibtype $out/lib/libtinfo$newsuffix.$dylibtype\n          ln -svf lib${library}$suffix.$dylibtype.5 $out/lib/libtinfo$newsuffix.$dylibtype.5\n        fi\n      fi\n    done\n    for statictype in a dll.a la; do\n      if [ -e \"$out/lib/lib${library}$suffix.$statictype\" ]; then\n        ln -svf lib${library}$suffix.$statictype $out/lib/lib$library$newsuffix.$statictype\n        if [ \"ncurses\" = \"$library\" ]\n        then\n          # make libtinfo symlinks\n          ln -svf lib${library}$suffix.$statictype $out/lib/libtinfo$newsuffix.$statictype\n        fi\n      fi\n    done\n    ln -svf ${library}$suffix.pc $dev/lib/pkgconfig/$library$newsuffix.pc\n  done\ndone\n\n# add pkg-config aliases for libraries that are built-in to libncurses(w)\nfor library in tinfo tic; do\n  for suffix in \"\" w; do\n    ln -svf ncurses$suffix.pc $dev/lib/pkgconfig/$library$suffix.pc\n  done\ndone\n\n# move some utilities to $bin\n# these programs are used at runtime and don't really belong in $dev\nmoveToOutput \"bin/clear\" \"$out\"\nmoveToOutput \"bin/reset\" \"$out\"\nmoveToOutput \"bin/tabs\" \"$out\"\nmoveToOutput \"bin/tic\" \"$out\"\nmoveToOutput \"bin/tput\" \"$out\"\nmoveToOutput \"bin/tset\" \"$out\"\nmoveToOutput \"bin/captoinfo\" \"$out\"\nmoveToOutput \"bin/infotocap\" \"$out\"\nmoveToOutput \"bin/infocmp\" \"$out\"\n",
      "preConfigure": "export PKG_CONFIG_LIBDIR=\"$dev/lib/pkgconfig\"\nmkdir -p \"$PKG_CONFIG_LIBDIR\"\nconfigureFlagsArray+=(\n  \"--libdir=$out/lib\"\n  \"--includedir=$dev/include\"\n  \"--bindir=$dev/bin\"\n  \"--mandir=$man/share/man\"\n  \"--with-pkg-config-libdir=$PKG_CONFIG_LIBDIR\"\n)\n",
      "preFixup": "rm \"$out\"/lib/*.a\n",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "setOutputFlags": "",
      "src": "/nix/store/xid07k4r865vgqjfls4rcr50rl405wjy-ncurses-6.4.tar.gz",
      "stdenv": "/nix/store/c4j0isnb6475nnx6q3cy2fl57m4hsik7-stdenv-linux",
      "strictDeps": "1",
      "system": "i686-linux",
      "version": "6.4"
    },
    "inputDrvs": {
      "/nix/store/6d72calmqyp4kb05kamxyslmpqz3bx31-ncurses-6.4.tar.gz.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/gra15bc114lx8gfi9vqri5i41931qhbp-pkg-config-wrapper-0.29.2.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/n5w0k7nqdp88q8975nfbxm0an7iy00mq-bash-5.2p26.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qw516d02xs969z2kq6na4yv377fxsiz1-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "ncurses-abi5-compat-6.4",
    "outputs": {
      "dev": {
        "path": "/nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev"
      },
      "man": {
        "path": "/nix/store/qi0wmbnml34p4lbpcx8hn5dy4px8p1fm-ncurses-abi5-compat-6.4-man"
      },
      "out": {
        "path": "/nix/store/3hslqdwi1f2dh9ql8b2757kkqjzfqjrv-ncurses-abi5-compat-6.4"
      }
    },
    "system": "i686-linux"
  }
}
```
maybe notable: ncurses system is `i686-linux`

but anyways realising, `nix-store -r /nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv` does at least throw the aforemantioned error:
```
this derivation will be built:
  /nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv
building '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv'...
error: builder for '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv' failed to produce output path for output 'dev' at '/nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv.chroot/nix/store/w96w6avxl47j6j6qvps92b1afffn83x3-ncurses-abi5-compat-6.4-dev
```
