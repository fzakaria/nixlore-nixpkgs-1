From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Sat, 17 Aug 2024 07:25:47 +0000
Message-ID: <331327.c2294739910@nixpkgs.nixlore.dev>
In-Reply-To: <331327@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#issuecomment-2294739910
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between `0.1.10` and `0.1.16` upstream had changes in these tests and in `flake.nix` removed skipping them on darwin:
https://github.com/DeterminateSystems/fh/commit/9aaef309737ccb2f991697b8b2821ae68e464555
Which would suggests they should work now (?).
Considering package already has `__darwinAllowLocalNetworking = true;` from before, skipping them on darwin seems like the best idea I have.
