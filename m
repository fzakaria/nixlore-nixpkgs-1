From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nyan
Date: Thu, 03 Apr 2025 21:22:11 +0000
Message-ID: <389710.c2776946659@nixpkgs.nixlore.dev>
In-Reply-To: <389710@nixpkgs.nixlore.dev>
References: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710#issuecomment-2776946659
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's a difference that doesn't show up in the otool output... perhaps there's flags to otool to show other aspects of the file?

I was able to fix this! 🎉 It turns out the issue wasn’t just `LC_UUID`, but also Macos ad-hoc code signing. Adding both `-Wl,-no_uuid` and `-Wl,-no_adhoc_codesign` to `LDFLAGS` made the build fully reproducible. Although I'm still not sure why otool couldn't spot the difference even after trying different flags :(
Found [this article](https://www.smileykeith.com/2021/10/05/codesign-m1/) really helpful
