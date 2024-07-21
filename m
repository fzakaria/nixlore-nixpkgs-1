From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild policy for tiny packages is unclear
Date: Sun, 21 Jul 2024 00:11:16 +0000
Message-ID: <288515.c2241344610@nixpkgs.nixlore.dev>
In-Reply-To: <288515@nixpkgs.nixlore.dev>
References: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515#issuecomment-2241344610
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the high number is seen as problematic because we only have metrics for global average jobs/second rate, not for only the emacsPackages.

It seems likely that building only the emacsPackages nets you a much higher jobs/second than pkgs but that has not been experimentally confirmed. Until that is measured, we have to assume the global average rate and 6k would be way too many rebuilds for master at that rate. 

What one must also understand here though is that the high number alone could be a cause for slowdown because hydra is just a slog. Hydra is a bottleneck that sets a maximum rate on jobs/second, no matter how large that job is. I don't think we know this maximum rate.
