From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: disable webrtc-audio-processing if unavailable
Date: Tue, 10 Sep 2024 10:46:27 +0000
Message-ID: <339012.c2340317469@nixpkgs.nixlore.dev>
In-Reply-To: <339012@nixpkgs.nixlore.dev>
References: <339012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339012#issuecomment-2340317469
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and given that we'll only ever used at most one, I don't understand what the point would be of keeping a list around?

Because we have to make a singleton out of the single value anyway, so just keeping everything in a list *feels* like less operations to me, even though it's probably exactly the same.

The part that stuck out to me personally was `lib.filter (x: x != null) [ webrtc-audio-processing' ]` as this looks a lot like and does the same thing as `lib.optionals` in this case.

Anyway, both implementations do the same thing, so my review is really not a blocker ^^
