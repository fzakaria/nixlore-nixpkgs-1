From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix `nativeMessagingHosts`
Date: Tue, 02 Apr 2024 09:11:05 +0000
Message-ID: <294972.c2031472471@nixpkgs.nixlore.dev>
In-Reply-To: <294972@nixpkgs.nixlore.dev>
References: <294972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294972#issuecomment-2031472471
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had misunderstood what `lib.getBin` actually does. I didn't realise that in the absence of a `bin` output, it would fall back to the `out` output. None of the packaged native messengers actually have any output other than `out` and so the use of `lib.getBin` is not the cause of the issue. Using `lib.getLib` is more appropriate, since the native messenger JSON files are in `$out/lib/mozilla/native-messaging-hosts/`, but, again, it's not currently an issue. This PR wouldn't actually have fixed the issue.

I do want to create a PR to use `lib.getLib` instead of `lib.getBin`, but I currently have [this PR](https://github.com/NixOS/nixpkgs/pull/294971) open, and I'm waiting for that to be handled before opening another one. Not because it'd be dependent on the open one, but just because it's my first nixpkgs PR and I wanted to wait for it to be merged.
