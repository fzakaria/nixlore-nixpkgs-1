From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: fix playback for proxied video streaming
Date: Mon, 02 Dec 2024 08:47:04 +0000
Message-ID: <360926.c2510910101@nixpkgs.nixlore.dev>
In-Reply-To: <360926@nixpkgs.nixlore.dev>
References: <360926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360926#issuecomment-2510910101
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@999eagle I've had a look, that's actually another issue. The issue being fixed here is that there is no error message show and the player loading/buffering forever. This is currently only broken if DASH combined with proxied streaming is used.

You might need to add `services.invidious.sig-helper.enable` and generate po_token/visitor_data for your IP/session, see https://docs.invidious.io/installation/#generate-po_token-and-visitor_data-identities. I also needed to fetch videos via a VPN because Youtube blocked the IP ranges of my hoster.
