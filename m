From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-headless
Date: Wed, 15 Jan 2025 03:13:46 +0000
Message-ID: <372254.c2591552018@nixpkgs.nixlore.dev>
In-Reply-To: <372254@nixpkgs.nixlore.dev>
References: <372254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372254#issuecomment-2591552018
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason why an attribute you think should be cached isn't cached is that it's not the same derivation as the one hydra builds.

For this you should compare the derivation you attempted to build and the one hydra built successfully. I'd use `nix-diff` for that purpose. This will show you the differences between the derivations which will hopefully allow you to figure out how it's different and hopefully give clues why that is.
