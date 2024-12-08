From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpostal: Use real 1.1 release, add data files and enable tests
Date: Sun, 08 Dec 2024 13:22:24 +0000
Message-ID: <362841.c2525873614@nixpkgs.nixlore.dev>
In-Reply-To: <362841@nixpkgs.nixlore.dev>
References: <362841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362841#issuecomment-2525873614
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at https://github.com/NixOS/nixpkgs/pull/240179 (which was approved but for some reason wasn't merged) if you haven't already.

Basically, the libpostal data is only required by a subset of uses and it massively increases the closure size. Since one existing use case for libpostal is as a dependency of osmscout-server/pure-maps, which are mobile-focussed applications, installing gigabytes of unnecessary data is undesirable and should be gated behind an option.
