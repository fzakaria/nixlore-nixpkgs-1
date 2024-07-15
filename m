From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Mon, 15 Jul 2024 20:10:09 +0000
Message-ID: <326765.c2229311139@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2229311139
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I finally understand the problem you want to address. Like, a user will pass the ip string to a module that accept ipv4/6 type, and under the hood modules themselves will call `fromString` and other functions. That sounds reasonable to me. I just didn't want to create a library where all functions would accept a raw string (in our case aka lib.types.ipv4), because this would make the library less convenient for further development.
