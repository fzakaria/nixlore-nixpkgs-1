From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: wait for start notification to prevent startup race
Date: Wed, 13 Dec 2023 05:22:42 +0000
Message-ID: <273878.c1853287877@nixpkgs.nixlore.dev>
In-Reply-To: <273878@nixpkgs.nixlore.dev>
References: <273878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273878#issuecomment-1853287877
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, it may be redundant, but I'm not sure if it's redundant with respect to systemctl restart

It is indeed redundant.  `systemctl restart` is `systemctl stop` followed by `systemctl start` according to `man systemctl`.

> I think https://github.com/NixOS/nixpkgs/pull/273273 is probably good to keep because it's defensive.

I see #273273 as a workaround for an issue in the nebula service and this PR fixes that issue properly.
