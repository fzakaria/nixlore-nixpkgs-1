From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Thu, 27 Mar 2025 17:14:04 +0000
Message-ID: <393213.c2758838668@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2758838668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no reason to expect it’d break, but I’ll spin up a build.

@alyssais So: yes, Darwin cross works; no, it doesn’t work with GCC, even on `master`, because GCC upstream basically doesn’t support AArch64 macOS at all and we only apply the massive patch (from a GCC developer) for native compilers because in the past it had (since‐resolved) issues with cross. In other words, no regression that I can see.
