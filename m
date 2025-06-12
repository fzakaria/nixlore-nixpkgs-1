From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.shellFor`: Why is `packages` param a function?
Date: Thu, 12 Jun 2025 23:54:03 +0000
Message-ID: <415997.c2968468976@nixpkgs.nixlore.dev>
In-Reply-To: <415997@nixpkgs.nixlore.dev>
References: <415997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415997#issuecomment-2968468976
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it was done to make it clear that it should all come from a matching package set. It also mirrors the interface to `withPackages`. But it doesn't look like there's a technical reason for the interface to be designed this way (as is the case with e.g. `python3.withPackages`).

It seems like this is warranted since even with the function argument, people manage to hold it wrong (or maybe that is an argument against it?). So adding a compiler check is probably wise with both interface ideas.
