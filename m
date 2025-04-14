From: "sungmin-park" <sungmin-park@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Mon, 14 Apr 2025 09:21:52 +0000
Message-ID: <395096.c2801041544@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2801041544
X-GitHub-Login: sungmin-park
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle appears to require access to the .gradle folder to function correctly as its build cache. To work around this issue, ensure that the current user has write permissions for the build cache directory. Specifically, modify the permissions on:

`
/nix/store/3mjrbrhg2xcyamx0a85hfc6ymznhwzgs-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle/.gradle
`

By making this directory writable for the current user, the build system should be able to create and manage cache files as expected, thereby mitigating the issue encountered during the build process.

This workaround still does not resolve the issue when using Android Studio. Android Studio requires full support from the complete Android Gradle plugins to properly utilize the cache.
