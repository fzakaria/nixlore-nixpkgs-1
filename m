From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Tue, 02 Jul 2024 16:12:49 +0000
Message-ID: <322641.c2203720651@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2203720651
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As always Apple coming out with the most mind boggling behaviors that make no sense...

I'd rather not just ignore Xcode errors. Could we not just pipe it through `cat` first so it reads all lines?
```sh
    currVer=$($out/bin/xcodebuild -version | cat | head -n1)
```
Based on your description that should not fail right? Of course we should add a comment why the `cat` is there.
