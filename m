From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Sat, 17 May 2025 17:33:40 +0000
Message-ID: <406517.r2848359473@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#pullrequestreview-2848359473
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That looks like a good idea!

Tested after cherry-picking [the sole commit](https://github.com/NixOS/nixpkgs/pull/406517/commits/df6d2c05092e0232f69c31d7d098c9b09f9f291f) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/e06158e58f3adee28b139e9c2bcfcc41f8625b46):

*   `tsm-client.tests.test-gui` now takes 3 minutes instead of 5 minutes before
*   two of my private vm tests that do a lot of OCR are also accelerated: 168 seconds `->` 149 seconds and 231 seconds `->` 195 seconds

Altogether this seems to unlock a good potential of speed-up, and I like that as I'm often spending some time waiting for OCR in vm tests.

Notifying @K900 : maybe you want to have a look, as you seem to be the latest one who has [touched the ORC code](https://github.com/NixOS/nixpkgs/pull/375091).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
