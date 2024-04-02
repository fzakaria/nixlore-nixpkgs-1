From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Tue, 02 Apr 2024 17:16:27 +0000
Message-ID: <267263.c2032613393@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-2032613393
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it could help someone, here is a config which accepts all the android sdk licenses for flutter :
> 
> ```nix
> pkgs.androidenv.composeAndroidPackages {
>           toolsVersion = "26.1.1";
>           platformToolsVersion = "33.0.3";
>           buildToolsVersions = [ buildToolsVersionForAapt2 ];
>           includeEmulator = false;
>           emulatorVersion = "34.1.9";
>           platformVersions = [ "28" "29" "30" "31" ];
>           includeSources = false;
>           includeSystemImages = false;
>           systemImageTypes = [ "google_apis_playstore" ];
>           abiVersions = [ "armeabi-v7a" "arm64-v8a" ];
>           cmakeVersions = [ "3.10.2" ];
>           includeNDK = true;
>           ndkVersions = [ "22.0.7026061" ];
>           useGoogleAPIs = false;
>           useGoogleTVAddOns = false;
>         extraLicenses = [
>           "android-googletv-license"
>           "android-sdk-arm-dbt-license"
>           "android-sdk-license"
>           "android-sdk-preview-license"
>           "google-gdk-license"
>           "intel-android-extra-license"
>           "intel-android-sysimage-license"
>           "mips-android-sysimage-license"            
>        ];
>         };
> ```

Thanks, this worked! ♥️
Where did you get the license strings from?
