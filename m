From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msgpack-cxx: 6.1.1 -> 7.0.0
Date: Tue, 26 Nov 2024 17:02:52 +0000
Message-ID: <353400.c2501454031@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400#issuecomment-2501454031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well… as I understand it, FoundationDB has a test suite so good that they later went and founded a company about it. But I don’t know if it’s public or not, and we don’t seem to run any kind of tests in our derivation. My assumption is that the bump is probably fine, though, given the limited scope of the breaking change and the fact that in the past FoundationDB had been using versions from before the original breaking change (that was reverted more recently).

More to the point, though, our package is on a version from [May 2023](https://github.com/apple/foundationdb/releases/tag/7.1.32); we’re 402 commits and a whole bunch of versions behind the 7.1 release branch we’re on, and as far as the latest release goes, it seems that they’re up to 7.3. I understand that FoundationDB is meant to be highly robust already, but that still seems somewhat concerning for production use to me; there have been [quite a few bug fixes](https://apple.github.io/foundationdb/release-notes/release-notes-710.html) since our version. I can’t find a support policy but it doesn’t seem like they’re supporting versions older than 7.1 so I assume that the next major release might leave us on an EOL version.

@thoughtpolice Are you still interested in maintaining FoundationDB in NixOS? Do you know if anyone is using it?
