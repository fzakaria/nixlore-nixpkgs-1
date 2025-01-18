From: "DanielSincere" <DanielSincere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodegen: init at 2.42.0
Date: Sat, 18 Jan 2025 22:30:49 +0000
Message-ID: <367199.c2600212360@nixpkgs.nixlore.dev>
In-Reply-To: <367199@nixpkgs.nixlore.dev>
References: <367199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367199#issuecomment-2600212360
X-GitHub-Login: DanielSincere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, love that xcodegen is supported here. However, it's not installed correctly. I'm getting the following errors when I run it, which results a different xcodeproj file when running xcodegen when installed by [homebrew](https://brew.sh) or [mint](https://github.com/yonaskolb/Mint). I cannot switch to Nix until this is resolved, as I rely on xcodegen.

Here is my error
```
Running `xcodegen generate -s ./xcodegen.yml`
⚙️  Generating plists...
⚙️  Generating project...
No "base" settings found
No "debug config" settings found
No "release config" settings found
No "iOS" settings found
⚙️  Writing project...
```

I see that @DimitarNestorov received a similar error [here](https://github.com/NixOS/nixpkgs/pull/367199#issuecomment-2564647131).

The missing files are static settings files packaged along side the xcodegen binary, from the `SettingsPresets` folder in [source code](https://github.com/yonaskolb/XcodeGen/tree/master/SettingPresets).
