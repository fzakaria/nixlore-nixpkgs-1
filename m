From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aider-chat: 0.84.0 -> 0.85.0, update homepage
Date: Tue, 01 Jul 2025 01:30:16 +0000
Message-ID: <421269.c3021377459@nixpkgs.nixlore.dev>
In-Reply-To: <421269@nixpkgs.nixlore.dev>
References: <421269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421269#issuecomment-3021377459
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding a `pname` for each variant and used `rec` with `mkIf pname nix-update-script {}`, but all variants still ended up getting the script. My guess is that it's due to the use of `rec`, while Python packages don’t support `finalAttrs` yet.

The only workaround I can think of is moving `updateScript` to `all-packages.nix`, but that feels quite ugly.
