From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix: declares dep on olm as optional but depends unconditionally
Date: Tue, 20 Aug 2024 13:02:41 +0000
Message-ID: <336052.c2298809378@nixpkgs.nixlore.dev>
In-Reply-To: <336052@nixpkgs.nixlore.dev>
References: <336052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336052#issuecomment-2298809378
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the main bridges are being rewritten in Go. https://mau.fi/blog/2024-h1-mautrix-updates/

The signal and WhatsApp bridges aren't yet ready for release.

All of the go bridges will rely on libolm until we can figure out the issues with goolm.

We should not disable encryption by default in mautrix. The general consensus in the matrix community is that the attacks soatok resurfaced have been known for a while and are not practically exploitable, thus most people are going to continue using libolm. Migrating to vodozemac is going continue to be fairly gradual.
