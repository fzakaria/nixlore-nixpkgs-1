From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 4.14.9 -> 4.14.12
Date: Mon, 05 Feb 2024 16:50:50 +0000
Message-ID: <285603.c1927460139@nixpkgs.nixlore.dev>
In-Reply-To: <285603@nixpkgs.nixlore.dev>
References: <285603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285603#issuecomment-1927460139
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see only the following errors in the current build log
```
/tmp/nix-build-telegram-desktop-4.14.13.drv-0/source/Telegram/lib_webrtc/webrtc/platform/mac/webrtc_environment_mac.mm:54:14: error: use of undeclared identifier 'kAudioObjectPropertyElementMain'; did you mean 'kAudioObjectPropertyElementName'?
        .mElement = kAudioObjectPropertyElementMain,
                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                    kAudioObjectPropertyElementName
```
It seems it's since macOS 12.0 but nixpkgs has SDK 11.0 so replacing all the occurrences of `kAudioObjectPropertyElementMain` with `kAudioObjectPropertyElementMaster` is likely the solution
