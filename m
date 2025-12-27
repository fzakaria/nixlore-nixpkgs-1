From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Sat, 27 Dec 2025 23:40:44 +0000
Message-ID: <332935.r3614464734@nixpkgs.nixlore.dev>
In-Reply-To: <332935@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#pullrequestreview-3614464734
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`logLevel` option looks good

for `logFormat`, mixing enum-of-strings and arbitrary strings in the same option is not a good idea. If someone mistypes `logFormat = "aggent", then instead of a helpful error message at eval time, they get logs filled with "aggent".

Instead should use either `types.coercedTo types.attrTag` or have another option `customLogFormat` that's used when `logFormat = "custom"`
