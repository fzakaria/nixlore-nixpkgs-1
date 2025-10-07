From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 07 Oct 2025 04:53:59 +0000
Message-ID: <359366.c3375192025@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-3375192025
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something I'm conflicted about as I start working on Darwin packages; I even learned the hard way how the Wayback Machine works here: #442057

Regarding legality, I agree it feels like a gray area.

I also have a security question: 
`When packaging proprietary software with mirrored links, how can we be absolutely sure the file wasn't tampered with before the hash was initially recorded and frozen? `

While the Wayback Machine might be marginally safer than user-submitted mirrors (_don't search for packages using Dropbox/Google Drive links if faint of heart_), I still question the initial verification step.

Finally, I'm curious: Do we have any fetchers that allow for URL fallback? 

For example: when a PR is submitted we use the upstream URL as the primary source, but over time, when the upstream link dies it automatically falls back to mirrors, checking against the original upstream-verified hash.

Would it be safer (legally as well) if we did it that way?
