From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Wed, 15 Jan 2025 23:06:14 +0000
Message-ID: <358795.c2594116822@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2594116822
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more digging! It appears `xcodebuild` is also redirecting stderr to stdout inside devshells.

I identified this by adding output redirection to the command:

```bash
xcodebuild -workspace "/Users/.../ios/MyProject.xcworkspace" -scheme "Project" -sdk "iphonesimulator" -configuration "Debug" -showBuildSettings "-json" > output.txt 2> error.txt
```

The results were showing that:
* Inside devshell: `error.txt` is empty and stdout is polluted with warnings
* Outside devshell: `error.txt` contains the warnings and stdout is clean

Long story short - could this be because `xcodebuild` is using `xcrun` under the hood? I'd be happy to help test a fix, though I'll need some guidance as I'm still a noob Nixer.

This really brings us back to the earlier question:

> What about xcrun? Does it make sense to use Apple's provided version rather than our current patching approach? If so, how can we implement this?

I would love to hear your thoughts on this.
