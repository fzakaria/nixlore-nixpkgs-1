From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Sat, 09 Aug 2025 18:46:27 +0000
Message-ID: <419337.c3172027941@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#issuecomment-3172027941
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can backport most of this, but that would have to go through staging, in this case `staging-25.05`.
We likely still end up in a short period where internal APIs and hashes don't align.

Thankfully, the failure mode of this is a loud hard-error, so it will be obvious when this happens.

The only thing this affects are major version bumps, both `chromium` and `electron-source`.
Since `electron` follows every second `chromium` stable release, there will likely only be 1-2 new major `electron-source` in the remaining lifetime of `release-25.05`.

I can assure you, @TomaSajt, that this is on my radar and I won't deliberate break your update flow or make your work more painful than it needs to be, even if we have our differences.

I will keep an eye how quick this PR lands in `master` and will decide based on that. It's likely that `gn` in `release-25.05` will stay as and `gnChromium` gets a few more lines to handle the different FODs.

That would also have the added benefit of not having to go through `staging-25.05`.

How about the following: I will ping you if there is some unexpected manual intervention needed and if you don't hear from me, then there won't.
