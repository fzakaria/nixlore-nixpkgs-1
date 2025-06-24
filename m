From: "RoyalOughtness" <RoyalOughtness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trivalent Browser (previously known as hardened-chromium)
Date: Tue, 24 Jun 2025 22:19:34 +0000
Message-ID: <352131.c3002044212@nixpkgs.nixlore.dev>
In-Reply-To: <352131@nixpkgs.nixlore.dev>
References: <352131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352131#issuecomment-3002044212
X-GitHub-Login: RoyalOughtness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so in the end I assumed this would be true for Trivalent too :p

@surfaceflinger That's a fair assumption tbf, that sentence could be clarified.

But yeah, if you run chromium-based browsers with hardened_malloc, they won't start. 

> there's an open PR though

Our policies depend on interfaces from Fedora's SELinux policy package, so it unfortunately wouldn't be sufficient just to have the SELinux module present. You would need policy parity (aka the policy on NixOS would need to be as thorough for confining system processes as Fedora's, and then the trivalent policy would need to be ported most likely).

Also while I'm here, tagging @FliegendeWurst since there were issues around tracking versions last year. This has all changed since, for the better. We no longer build on copr, and new release info is published to Github releases: https://github.com/secureblue/Trivalent/releases
