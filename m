From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 14:54:57 +0000
Message-ID: <359918.c2507969499@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2507969499
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, I modified the code to print urls to [repo manifests which it fetches](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/nix-android-repo/src/main/kotlin/Repo.kt#L141-L142). Here's the list for `stable` channel (below)

both `repository2-3.xml` and `repository2-3.xml` contains links to aarch64 binaries
I guess `androidenv` should switch to these. 

Btw. how about upstreaming `android-nixpkgs` ? CC @tadfisher

```
https://dl.google.com/android/repository/repository2-3.xml
https://dl.google.com/android/repository/sys-img/android/sys-img2-4.xml
https://dl.google.com/android/repository/repository2-2.xml
https://dl.google.com/android/repository/sys-img/android-automotive/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-automotive-distantdisplay/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-automotive-multiwindow/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-wear/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-wear-cn/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-tv/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/android-desktop/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google_atd/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/aosp_atd/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google-tv/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google_apis/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google_apis_tablet/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google_apis_playstore/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/google_playstore_tablet/sys-img2-4.xml
https://dl.google.com/android/repository/sys-img/aosp_tablet/sys-img2-4.xml
https://dl.google.com/android/repository/glass/addon2-3.xml
https://dl.google.com/android/repository/addon2-3.xml
https://dl.google.com/android/repository/extras/intel/addon2-3.xml
```
