From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.8.0p2 -> 7.4.0p0
Date: Tue, 05 Dec 2023 23:17:40 +0000
Message-ID: <265641.c1841781595@nixpkgs.nixlore.dev>
In-Reply-To: <265641@nixpkgs.nixlore.dev>
References: <265641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265641#issuecomment-1841781595
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case others stumble over this, this change broke a filter script for me:
> Swap `link-auth` filter arguments and bump filter protocol version.
It was ambiguous in the case the user name would contain a '|' character.

Fixing was easy, the username is now the last argument instead of the one before (so 8th instead of 7th).
