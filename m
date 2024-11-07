From: "janbrasna" <janbrasna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: re-enable ssl_session_tickets
Date: Thu, 07 Nov 2024 16:40:44 +0000
Message-ID: <350018.c2462713316@nixpkgs.nixlore.dev>
In-Reply-To: <350018@nixpkgs.nixlore.dev>
References: <350018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350018#issuecomment-2462713316
X-GitHub-Login: janbrasna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to feed any concerns back to us [@mozilla/ssl-config-generator](https://github.com/mozilla/ssl-config-generator/) via issues or discussions — chances are if it's not good enough for you, it probably won't be for others, too;)

> it sounds like versions of nginx prior to 1.23.2 (released 2022-10-19) didn't make it easy to properly rotate the ticket encryption keys, but since that version it's now done automatically.

Their changelog makes it sound it's safe now, but from the mailinglist changeset it looked more like just a better GC at first glance — but I will look more deeply into what's the actual change: it's the OCT '22 commits here: https://github.com/nginx/nginx/commits/release-1.23.2/ if you want to inspect yourselves if that's reasonably safe for PFS.

> One other notable difference between the Mozilla settings and ours is Mozilla enables HSTS. I don't know if this is not included because it's new or if it's omitted intentionally, but I decided not to include it here

It's been around for years, but for these exact concerns downstream the HSTS is only behind a preference to help emit the correct headers and time spans, but also make it easy to consume configs without these.
