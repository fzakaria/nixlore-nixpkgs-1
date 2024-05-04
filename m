From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Sat, 04 May 2024 22:53:05 +0000
Message-ID: <280260.c2094494285@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-2094494285
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plot thickens. I just rebased on latest master, and the `vendorHash` changed. But subsequent builds still show the hash being static. Just as a sanity check, this is what I've tried to confirm that it is static:
1. I ran `nix-collect-garbage -d` with and without sudo
2. I ran `nix-build -A kluctl` and watched the whole build process including the vendor step.
3. I ran `nix-build -A kluctl --check`, which finished successfully.
4. I swapped one character in the `vendorHash` and rebuilt kluctl and its modules again, and the build failed with a mismatched `vendorHash`, showing the original hash that differs by one char as the expected one.

This process showed differences earlier when I still used `mktemp`, but now it does not.
