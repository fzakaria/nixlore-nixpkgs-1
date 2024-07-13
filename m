From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 11:14:14 +0000
Message-ID: <326770.c2226859056@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2226859056
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @prusnak. TelegramSwift updates quite frequently (it also has a [beta channel](https://install.appcenter.ms/users/keepcoder/apps/Telergam-Beta-Updated/distribution_groups/public)), includes an auto-updater which I am not sure how to disable and is most likely hard to build from source without XCode. If this derivation does not build it from source, then it's just a permanently outdated mirror of MAS. Also, its GitHub repo is not friendly (i.e. does not have version tags and most of the commits are named `- bugfixes`).

Sparkle - the auto-updater - can be disabled: https://apple.stackexchange.com/questions/237875/how-to-disable-sparkle-framework-updates-for-specific-app

https://sparkle-project.org/documentation/customization/

Going to mark this PR as draft until I can implement the fix for this.

Also, with the addition of an update script, the package can be kept up-to-date quite easily.

The source of truth won't be Github releases, but the Sparkle `versions.xml` file, which is what Homebrew uses:
https://osx.telegram.org/updates/versions.xml
