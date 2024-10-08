From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: fetching the same repo from different places causes a different FOD, incompatible with other fetchers
Date: Tue, 08 Oct 2024 16:05:28 +0000
Message-ID: <347212.c2400253042@nixpkgs.nixlore.dev>
In-Reply-To: <347212@nixpkgs.nixlore.dev>
References: <347212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347212#issuecomment-2400253042
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be honestly really annoying for FODs because as Atemu has pointed out, the resulting drv will always be considered different and will force a rebuild. The whole purpose of FODs is to determine content consistency, not consistency of the mirror url.

I do agree that naming it source can oftentimes be very misleading or just plain confusing to see in the /nix/store, but I feel like thats a trivial detail.

What we could do is directly expose the name attribute and allow maintainers to set it. That way, even if the source changes, so long as you provide the right name and content, the FOD should produce identical output.
