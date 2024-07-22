From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 23:42:31 +0000
Message-ID: <328937.c2243991103@nixpkgs.nixlore.dev>
In-Reply-To: <328937@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#issuecomment-2243991103
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gracicot: The point I was trying to make is that I have had to make workarounds before, to fix the exact issue that this PR is trying to fix.

However, I'm still worried about the way this is fixed. Are there going to be issues with reproducibility and the `.git` directory? Possibly sudden hash mismatches?

I've played around with the idea of creating bespoke tarballs of the vcpkg releases that contains the `.git` directory (The GitHub source tarballs doesn't provide `.git`), and use them as the source for vcpkg to work around the issue. It would be nice if it could be put under an official nix organization, and automated with CI somehow. It feels like a dirty solution, but if the `deepClone` turns out to be problematic, I don't see any better way that doesn't require patching the inner workings of vcpkg.
