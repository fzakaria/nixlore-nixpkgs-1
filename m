From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 29 Oct 2024 12:34:45 +0000
Message-ID: <350379.c2444088620@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2444088620
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, the latest here is:

- `_1` and `_2`-suffixed versions of everything added (except for the demo, which doesn't have a 2.x release)
- this is by moving `versions.json` to `versions-1.json` and adding `versions.json` for the v2 versions (the naming is such that future cherry-picks update the correct file)
- the `_1` packages are defined in terms of the unversioned packages instead of vice versa just so that the by-name CI check will leave me alone
- I haven't backported any of the upgrades beyond 2.0.8 because after that master moves factorio to the by-name hierarchy, which would make the diff here more complex / less readable I think; happy to do a followup for that

I'm mindful that nixos-24.11 is only about a month away, so if this is a tonne of effort, maybe it'll end up being not worth it, but honestly I'm interested in getting practice doing this kind of thing, so for my own efforts I don't really mind
