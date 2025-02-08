From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuinfo: disable tests
Date: Sat, 08 Feb 2025 17:23:10 +0000
Message-ID: <380285.c2645861004@nixpkgs.nixlore.dev>
In-Reply-To: <380285@nixpkgs.nixlore.dev>
References: <380285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380285#issuecomment-2645861004
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should, but maybe a discussion should be had.   Looking through the cpuinfo tests, it looks like every test is querying for cpu info.

One other option would be to only disable only the known_uarch checking, since this is the only one to really fail (at least on my system). But is it right to still rely on the rest of the tests inspecting the host cpu? Even if for now, with the current sandbox, that is possible?
