From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Thu, 17 Jul 2025 22:06:13 +0000
Message-ID: <414912.r3021433835@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#pullrequestreview-3021433835
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I had a chance to try this out. While I like the ability to source stuff out of tor :onion: I don't love the behavior of this function at all. The magic of picking different fetchers is **too** magic for me.

Instead, what I'd like to do is lean into the curl proxy business and have this "builder" be a `makeSetupHook` instead, where it gets added to the relevant fetcher using `nativeBuildInputs`.

That way, the derivation is clear about the sort of fetcher that it is using, and is _also_ clear about the addition of tor functionality.
