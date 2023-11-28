From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Jitsi
Date: Tue, 28 Nov 2023 21:37:04 +0000
Message-ID: <268636.c1830788500@nixpkgs.nixlore.dev>
In-Reply-To: <268636@nixpkgs.nixlore.dev>
References: <268636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268636#issuecomment-1830788500
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breakage is not a fault of `services.caddy` itself, but rather how @happysalada originally implemented `services.jitsi-meet.caddy.enable` two years ago in #140495.

https://github.com/NixOS/nixpkgs/blame/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8/nixos/modules/services/web-apps/jitsi-meet.nix#L484

I suspect it's due to the recent `sd` bump from `0.7.6` to `1.0.0` (#266185), which got merged roughly 3 weeks ago.
But I haven't looked that closely.

Not sure how much input I can provide here.
The resulting `Caddyfile` certainly provides lots of room for improvement.
