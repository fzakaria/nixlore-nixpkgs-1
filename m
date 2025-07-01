From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 01 Jul 2025 15:25:49 +0000
Message-ID: <421313.c3024513431@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#issuecomment-3024513431
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `fetchhg` now uses `lib.extendMkDerivation` (https://github.com/NixOS/nixpkgs/pull/421313/commits/ac1bc1bf91254dc9a1e01e6c1221cbb75dee9338). This is now a *more* significant change to `fetchhg` (which is why it's in a seperate commits so I can revert if needed).

For some reason, `lib.extendMkDerivation` doesn't automatically wrap with `lib.makeOverridable`. So while https://github.com/NixOS/nixpkgs/pull/421313/commits/ac1bc1bf91254dc9a1e01e6c1221cbb75dee9338 is definitely an improvement it also feels out of scope for this PR in a way that https://github.com/NixOS/nixpkgs/pull/421313/commits/46e998fc2e5f2f0076b6cf5d96c0e749e441ebf7 isn't.
