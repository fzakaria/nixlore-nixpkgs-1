From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio with nixpkgs-provided SDK does not work
Date: Mon, 11 Nov 2024 08:28:40 +0000
Message-ID: <355045.c2467523754@nixpkgs.nixlore.dev>
In-Reply-To: <355045@nixpkgs.nixlore.dev>
References: <355045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355045#issuecomment-2467523754
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, combination of nixified Android SDK and Android Studio has some weird quirks because Android Studio tries to manage SDK by itself.

In ideal scenario Android Studio would just use ANDROID_SDK_ROOT but as far as I can tell it first writes it to `local.properties` and then use it from here. This means that value of `sdk.dir`  in `local.properties` has to be kept to date with current nix store path for Android SDK which can change after rebuilds.
