From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Thu, 28 Nov 2024 10:42:17 +0000
Message-ID: <359152.c2505804804@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#issuecomment-2505804804
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hooks should be preferred than using a fetcher which include unpacking

Nix is a declarative language. Declarative languages work best when it's clear what they are declaring. Hiding the unpack step in a hook in nativeBuildInputs is a lot less clear than just saying that we're fetching a .deb or .rpm file instead, IMO. I'm not particularly happy that unpackPhase is used for transformation of `src` (e.g. decompression) at all, and would prefer that things like fetchzip were used instead, but that's beside the point.
