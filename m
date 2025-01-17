From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Fri, 17 Jan 2025 14:59:14 +0000
Message-ID: <358795.c2598552176@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2598552176
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was definitely it!

```
unset DEVELOPER_DIR
/usr/bin/xcrun --version
xcrun version 70.
```

I ended up with following shellHook:

```
export PATH=$(echo $PATH | sd "${pkgs.xcbuild.xcrun}/bin" "")
unset DEVELOPER_DIR
```

It does fix my issue with `xcodebuild` as well. Guess it was calling `xcrun` under the hood. Thank you so so much, @reckenrode!!
