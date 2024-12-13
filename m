From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: dontConfigure (by default)
Date: Fri, 13 Dec 2024 22:09:02 +0000
Message-ID: <360540.c2542461361@nixpkgs.nixlore.dev>
In-Reply-To: <360540@nixpkgs.nixlore.dev>
References: <360540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360540#issuecomment-2542461361
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% confident this worked. When I was setting up the bump for SILE @0.15.8 (see #364873) I ran into trouble getting a new hash for `fetchCargoTarball`. I was doing things manually and just blanked out the hash and tried to build the derivation expecting to get a hash error that I could just steal the hash from. Instead, `./configure` ran and errored out on tooling it expects as `nativeBuildInputs`! I manually added `dontConfigure = true;` back and tried again and got the hash error as expected. After entering the new hash, I was able to remove it again and it didn't try to run configure again, so apparently this is only a cold-cache problem.

In any case that wasn't what I expected this to have accomplished.
