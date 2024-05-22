From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutterVersions.stable: pin to flutterVersions.v3_19
Date: Wed, 22 May 2024 17:11:54 +0000
Message-ID: <313711.c2125356468@nixpkgs.nixlore.dev>
In-Reply-To: <313711@nixpkgs.nixlore.dev>
References: <313711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313711#issuecomment-2125356468
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When flutter 3.22.0 came out it became both the latest and stable version of flutter. it doesn't make sense to mark 3.19.X as stable. If a package in nixpkgs needs flutter 3.19 then it should use the package named `flutter319`, and not `flutter`.

If packages like `yubioath-flutter` and `flet-client-flutter` only work on flutter 3.19, then they should use `flutter319.buildFlutterApplication` rather than `flutter.buildFlutterApplication`. 

I've also mentioned it in the matrix room for flutter+nix: I think flutter apps in nixpkgs should be required to specify a flutter version. like `flutter319` and `flutter322` instead of using `flutter`.
