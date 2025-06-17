From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 15:33:06 +0000
Message-ID: <417512.c2980848909@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980848909
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The unix timestamp is `Tue Jun 17 2025 14:45:14 GMT+0000`. So roughly 15 minutes in

Looks like the job ran at 13:57 and the reset is at 14:45, so yes we're roughly 15m into our hourly window... And we've already made a fair number of requests.

If we extrapolate out to an hour, `650*4` is 2600, so roughly half our ratelimit. I can definitely see this creeping up over time, if we're not careful; both due to increasing workflows and increasing PR events.
