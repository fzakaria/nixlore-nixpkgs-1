From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Tue, 06 Feb 2024 14:24:38 +0000
Message-ID: <286580.c1929828540@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1929828540
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure that’s way too aggressive for marking things broken, but I won’t be able to dig into it until later this evening. 

The reason for marking Wayland support broken on Darwin is because the `wayland` derivation builds, so Wine tries to build with support and fails.

I’ll defer to the Linux maintainers whether `x11Support` should be enabled in the minimal build on Linux. It may be that minimal is meant for headless use cases.

(This exchange makes me wonder if Wine should be building with libpcap on Darwin. Upstream’s build does. I can address that in my Darwin cleanup PR.)
