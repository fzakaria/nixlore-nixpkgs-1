From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shairport-sync 4.3.4 crashes upon streaming
Date: Sun, 01 Dec 2024 20:35:40 +0000
Message-ID: <360768.c2510241060@nixpkgs.nixlore.dev>
In-Reply-To: <360768@nixpkgs.nixlore.dev>
References: <360768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360768#issuecomment-2510241060
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that this is related to `ffmpeg` 7, which requires changes that were made upstream but haven't been released yet. See https://github.com/mikebrady/shairport-sync/issues/1876 for reference. Oh wait, it seems you already have gotten that far in your upstream issue.

I should be able to look into backporting the necessary changes as a patch tomorrow for the package, unless someone gets to that first.

In the meantime, I've been using a newer commit to fix this. The overlay is [here](https://github.com/jwillikers/piceiver/blob/ed61cf9b73a8a149c2186ad6775a13fe96d51730/overlays/default.nix#L344-L354) in case it helps.
