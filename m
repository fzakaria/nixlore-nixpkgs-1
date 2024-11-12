From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvloop: use system libuv
Date: Tue, 12 Nov 2024 22:00:06 +0000
Message-ID: <351870.c2471670328@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870#issuecomment-2471670328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI: The call to `build_libuv` is in the else clause and only happens when use_system_libuv is `False`. This in turn means that if it gets built, the toggle didn't get propagated correctly.

https://github.com/MagicStack/uvloop/blob/7bb12a174884b2ec8b3162a08564e5fb8a5c6b39/setup.py#L193-L208
