From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 17:58:53 +0000
Message-ID: <359918.c2508215194@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2508215194
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hadilq thanks! I commented on the PR

> After this introduction, let's talk about android-nixpkgs. It uses Kotlin to download the whole SDK in one nix package, so if you change a single thing in your SDK description, it has to download the whole thing again! 

I don't believe this to be the case. The Kotlin code is used only to download repo manifests and generate [xml](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/add-ons-addon-google-apis-google-10.xml) and [nix](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/default.nix) files in [this directory](https://github.com/tadfisher/android-nixpkgs/tree/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels). This is similar to how [generate.sh](https://github.com/NixOS/nixpkgs/blob/74831549826cb12b58952e92b6827e2e2110b25f/pkgs/development/mobile/androidenv/generate.sh) is used in `androidenv`.
