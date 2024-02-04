From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 14:44:00 +0000
Message-ID: <286172.c1925780888@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925780888
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing.

I initially had the mode as `nullOr str`, but `os.chmod` complained about that. So that's when I made it `nullOr int`. Not sure how to represent file permissions properly in NixOS modules.

I'm a bit surprised, that the final config still has `null` values, since the renderer filters out `null` values. Have to recheck the code path.
