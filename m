From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: issue warnings when mozilla location service is set
Date: Sat, 20 Jul 2024 14:01:04 +0000
Message-ID: <325430.c2241160479@nixpkgs.nixlore.dev>
In-Reply-To: <325430@nixpkgs.nixlore.dev>
References: <325430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325430#issuecomment-2241160479
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I imagine most users actually never explicitly configures geoclue2 themselves and it is the desktop environment modules that enable geoclue2 for them. I guess it will be a surprise for these users to see this warning showing up for them.

Since the mozilla url is already not working now, I honestly will still prefer following the default changes in https://gitlab.freedesktop.org/geoclue/geoclue/-/merge_requests/177, and issue warnings when they explicitly enable wifi and 3g sources [but not properly providing a wifi url](https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/0ad504ec11f6a343ec3369363ce1d6b15c488244/src/gclue-config.c#L588-L597). We of course can also mention this in release notes.
